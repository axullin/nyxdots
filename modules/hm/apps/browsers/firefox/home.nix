{
  flake.modules.homeManager.firefox-hm =
    {
      inputs,
      lib,
      pkgs,
      ...
    }:
    let
      addons = (pkgs.extend inputs.firefox-addons.overlays.default).firefox-addons;

      pinned = with addons; [ ublock-origin ];

      extensions =
        with addons;
        [
          onepassword-password-manager
          yomitan
          tridactyl
          darkreader
          sponsorblock
          dearrow
          return-youtube-dislikes
          youtube-recommended-videos
          multi-account-containers
        ]
        ++ pinned;

      buttonId =
        addon:
        lib.stringAsChars (c: if builtins.match "[a-z0-9_-]" c == null then "_" else c) (
          lib.toLower addon.addonId
        )
        + "-browser-action";

      blankPage = "chrome://browser/content/blanktab.html";

      toolbarState = {
        currentVersion = 28;
        newElementCount = 0;
        seen = map buttonId extensions;
        dirtyAreaCache = [ ];
        placements = {
          widget-overflow-fixed-list = [ ];
          unified-extensions-area = map buttonId (lib.subtractLists pinned extensions);
          toolbar-menubar = [ "menubar-items" ];
          nav-bar = [
            "back-button"
            "forward-button"
            "urlbar-container"
            "downloads-button"
          ]
          ++ map buttonId pinned
          ++ [ "unified-extensions-button" ];
          TabsToolbar = [
            "tabbrowser-tabs"
            "new-tab-button"
          ];
          vertical-tabs = [ ];
          PersonalToolbar = [ "personal-bookmarks" ];
        };
      };
    in
    {
      nyx.impermanence.directories = [ ".mozilla/firefox" ];

      programs.firefox = {
        enable = true;
        configPath = ".mozilla/firefox";
        nativeMessagingHosts = [ pkgs.tridactyl-native ];

        profiles.default = {
          id = 0;
          isDefault = true;
          extensions.packages = extensions;

          search = {
            force = true;
            default = "ddg";
            privateDefault = "ddg";
            engines = {
              startpage = {
                name = "Startpage";
                urls = [ { template = "https://www.startpage.com/sp/search?query={searchTerms}"; } ];
                definedAliases = [ "!s" ];
              };
              nix-packages = {
                name = "Nix Packages";
                urls = [ { template = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}"; } ];
                definedAliases = [ "@np" ];
              };
              github = {
                name = "GitHub";
                urls = [ { template = "https://github.com/search?q={searchTerms}&type=repositories"; } ];
                definedAliases = [ "@gh" ];
              };
            };
          };

          settings = {
            "extensions.autoDisableScopes" = 0;
            "browser.uiCustomization.state" = builtins.toJSON toolbarState;
            "browser.toolbarbuttons.introduced.sidebar-button" = true;

            "browser.startup.page" = 3;
            "browser.startup.homepage" = blankPage;
            "browser.newtabpage.enabled" = false;
            "browser.newtabpage.activity-stream.showSponsored" = false;
            "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;

            "browser.urlbar.quicksuggest.enabled" = false;
            "browser.urlbar.suggest.quicksuggest.all" = false;
            "browser.urlbar.suggest.quicksuggest.sponsored" = false;
            "browser.urlbar.suggest.quicksuggest.nonsponsored" = false;
            "browser.urlbar.trending.featureGate" = false;
            "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons" = false;
            "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features" = false;
            "browser.discovery.enabled" = false;
            "extensions.getAddons.showPane" = false;
            "extensions.htmlaboutaddons.recommendations.enabled" = false;
            "browser.preferences.moreFromMozilla" = false;
            "browser.aboutwelcome.enabled" = false;
            "browser.startup.homepage_override.mstone" = "ignore";
            "startup.homepage_welcome_url" = "";
            "browser.uitour.enabled" = false;
            "browser.shell.checkDefaultBrowser" = false;
            "browser.aboutConfig.showWarning" = false;
            "full-screen-api.warning.timeout" = 0;

            "datareporting.policy.dataSubmissionEnabled" = false;
            "datareporting.healthreport.uploadEnabled" = false;
            "toolkit.telemetry.enabled" = false;
            "app.shield.optoutstudies.enabled" = false;

            "browser.contentblocking.category" = "strict";
            "privacy.globalprivacycontrol.enabled" = true;
            "dom.security.https_only_mode" = true;
            "network.prefetch-next" = false;

            "browser.ai.control.default" = "blocked";
            "browser.ml.enable" = false;
            "browser.ml.chat.enabled" = false;
            "browser.ml.chat.sidebar" = false;
            "browser.ml.linkPreview.enabled" = false;
            "browser.tabs.groups.smart.enabled" = false;
            "browser.tabs.groups.smart.userEnabled" = false;
            "extensions.ml.enabled" = false;

            "signon.rememberSignons" = false;
            "signon.generation.enabled" = false;
            "browser.formfill.enable" = false;
            "extensions.formautofill.addresses.enabled" = false;
            "extensions.formautofill.creditCards.enabled" = false;
          };
        };
      };

      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "text/html" = "firefox.desktop";
          "application/xhtml+xml" = "firefox.desktop";
          "x-scheme-handler/http" = "firefox.desktop";
          "x-scheme-handler/https" = "firefox.desktop";
        };
      };

      xdg.configFile."tridactyl/tridactylrc".text = ''
         " Make this file the only source of settings
        sanitise tridactyllocal tridactylsync

        colourscheme dark
        set newtab about:blank

        " Same as the defaults, change these to swap the direction
        bind J tabprev
        bind K tabnext

        " Leave Ctrl shortcuts to Firefox
        unbind <C-a>
        unbind <C-b>
        unbind <C-d>
        unbind <C-e>
        unbind <C-f>
        unbind <C-i>
        unbind <C-o>
        unbind <C-u>
        unbind <C-v>
        unbind <C-x>
        unbind <C-y>
        unbind <C-6>

        " Keys off on these sites. Shift+Escape toggles them back on
        autocmd DocStart ^https?://([^/]*\.)?youtube\.com/ mode ignore
        autocmd DocStart ^https?://[^/]+:8006/ mode ignore
      '';
    };
}

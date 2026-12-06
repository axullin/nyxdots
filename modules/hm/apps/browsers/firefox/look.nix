{
  flake.modules.homeManager.firefox-look-hm =
    { lib, ... }:
    let
      font = "JetBrainsMono Nerd Font";
      theme = {
        bg = "#000000";
        bg-alt = "#111111";
        bg-active = "#1f1f1f";
        fg = "#cccccc";
        fg-dim = "#777777";
        border = "#2a2a2a";
        accent = "#cccccc";
        font = "\"${font}\", monospace";
        font-size = "14px";
        height = "34px";
      };

      scale = "1.25";

      fontPrefs = lib.listToAttrs (
        lib.concatMap
          (
            group:
            map (kind: lib.nameValuePair "font.name.${kind}.${group}" font) [
              "serif"
              "sans-serif"
              "monospace"
            ]
          )
          [
            "x-western"
            "x-cyrillic"
            "el"
            "x-unicode"
          ]
      );

      themeVars = lib.concatLines (
        [ ":root {" ] ++ lib.mapAttrsToList (name: value: "  --nyx-${name}: ${value};") theme ++ [ "}" ]
      );
    in
    {
      programs.firefox.profiles.default = {
        userChrome = themeVars + ''
          /* Colors, font and sizes come from the theme above. */
          :root {
            --toolbox-background-color: var(--nyx-bg) !important;
            --toolbox-background-color-inactive: var(--nyx-bg) !important;
            --toolbox-text-color: var(--nyx-fg) !important;
            --toolbox-text-color-inactive: var(--nyx-fg-dim) !important;
            --toolbar-background-color: var(--nyx-bg) !important;
            --toolbar-text-color: var(--nyx-fg) !important;
            --toolbar-field-background-color: var(--nyx-bg-alt) !important;
            --toolbar-field-background-color-focus: var(--nyx-bg-alt) !important;
            --toolbar-field-text-color: var(--nyx-fg) !important;
            --toolbar-field-text-color-focus: var(--nyx-fg) !important;
            --toolbar-field-border-color: transparent !important;
            --toolbar-field-border-color-focus: var(--nyx-accent) !important;
            --tab-background-color-selected: var(--nyx-bg-active) !important;
            --tab-background-color-hover: var(--nyx-bg-alt) !important;
            --tab-text-color-selected: var(--nyx-fg) !important;
            --sidebar-background-color: var(--nyx-bg) !important;
            --sidebar-text-color: var(--nyx-fg) !important;
            --panel-background-color: var(--nyx-bg-alt) !important;
            --panel-text-color: var(--nyx-fg) !important;
            --panel-border-color: var(--nyx-border) !important;
            --chrome-content-separator-color: var(--nyx-border) !important;
            --tabs-navbar-separator-color: transparent !important;
            --focus-outline-color: var(--nyx-accent) !important;

            --tab-border-radius: 0 !important;
            --toolbarbutton-border-radius: 0 !important;
            --urlbar-border-radius: 0 !important;
            --button-border-radius: 0 !important;
            --border-radius-xsmall: 0 !important;
            --border-radius-small: 0 !important;
            --border-radius-medium: 0 !important;
            --border-radius-large: 0 !important;
            --border-radius-xlarge: 0 !important;
            --panel-border-radius: 0 !important;
            --tab-box-shadow-selected: none !important;
            --content-area-shadow: none !important;

            --tab-min-height: var(--nyx-height) !important;
            --tab-margin-block: 0px !important;
            --tab-border-color-selected: transparent !important;
            --tab-border-color-accent: none !important;
            --urlbarview-background-color-selected: var(--nyx-bg-active) !important;
            --urlbarview-background-color-hover: var(--nyx-bg-active) !important;
          }

          #navigator-toolbox, #urlbar, menupopup, panel, tooltip {
            font-family: var(--nyx-font) !important;
            font-size: var(--nyx-font-size) !important;
          }

          #navigator-toolbox {
            background: var(--nyx-bg) !important;
            border-bottom: 1px solid var(--nyx-border) !important;
          }

          #nav-bar, #TabsToolbar {
            height: var(--nyx-height) !important;
            min-height: 0 !important;
            margin: 0 !important;
            padding: 0 !important;
            border: none !important;
            background: none !important;
          }

          .titlebar-spacer, .titlebar-buttonbox-container, #stop-reload-button,
          #firefox-view-button, #alltabs-button, #sidebar-button {
            display: none !important;
          }

          .tabbrowser-tab {
            padding: 0 !important;
            color: var(--nyx-fg-dim);
          }

          .tabbrowser-tab[selected] {
            color: var(--nyx-fg);
          }

          .tab-background {
            margin: 0 !important;
            border-radius: 0 !important;
            outline: none !important;
            box-shadow: none !important;
          }

          .tab-background[selected] {
            background: var(--nyx-bg-active) !important;
            border: none !important;
            box-shadow: inset 0 2px 0 var(--nyx-accent) !important;
          }

          #tabbrowser-tabbox, #tabbrowser-tabpanels, .browserContainer,
          .browserStack, #tabbrowser-tabpanels browser {
            border-radius: 0 !important;
            box-shadow: none !important;
            outline: none !important;
          }

          #tabbrowser-tabpanels, .browserStack, #tabbrowser-tabpanels browser {
            margin: 0 !important;
          }

          #tabbrowser-tabpanels {
            background: var(--nyx-bg) !important;
          }
        '';

        userContent = ''
          @-moz-document url("chrome://browser/content/blanktab.html"), regexp("moz-extension://[^/]*/static/newtab\\.html") {
            :root, body { background: ${theme.bg} !important; }
          }
        '';

        settings = fontPrefs // {
          "browser.display.use_document_fonts" = 0;
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "layout.css.devPixelsPerPx" = scale;
          "browser.uidensity" = 1;
          "browser.compactmode.show" = true;
          "browser.tabs.inTitlebar" = 0;
          "browser.toolbars.bookmarks.visibility" = "never";
          "browser.theme.content-theme" = 0;
          "browser.theme.toolbar-theme" = 0;
          "ui.systemUsesDarkTheme" = 1;
          "layout.css.prefers-color-scheme.content-override" = 0;
          "extensions.activeThemeID" = "firefox-compact-dark@mozilla.org";
          "sidebar.verticalTabs" = false;
          "ui.prefersReducedMotion" = 1;
          "sidebar.animation.enabled" = false;
        };
      };
    };
}

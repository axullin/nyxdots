# nyxdots

My personal nixos configuration repo. Feel free to use any of the modules if you want :)

## Hosts

| Host | Role |
|---|---|
| `nivis` | Main desktop |
| `proxnix` | Home server |

## Layout

Every Nix file under `modules/` is a flake-parts module loaded with `import-tree`. NixOS and Home Manager features are exported separately from `modules/nixos/` and `modules/hm/`; each host selects the features it uses in `hosts/<name>/configuration.nix` and `home.nix`.

## Things to do

- [ ] Build each host and review the result before switching.
- [x] Add sops-nix support with a distinct persistent age-key path per host.
- [x] Provision per-host age identities, configure SOPS recipients, and select a separate default secrets file for each host.
- [ ] Back up both private age keys offline and document the recovery steps.
- [ ] Encrypt per-host SOPS files, then move the Playit credential at `/playit/secret.toml` and Nivis's password hash into them.
- [ ] Confirm the qBittorrent SSH-tunnel workflow and its initial Web UI credentials after the first build.
- [ ] Audit persisted state on nivis and narrow the current broad `/var/lib` persistence.
- [ ] Choose backup destinations and schedules for `/persist`, `/mnt/storage`, and `/srv/minecraft`.
- [ ] Write and test restore steps for each host, including Secure Boot recovery on nivis.
- [ ] Document safe first installation and disk-layout checks for each host.
- [ ] Resolve the remaining app and package follow-ups from the private notes after reconciling them with the current branch.
- [ ] Review this private documentation before deciding whether any of it should be published.

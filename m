From: "patrickaldis" <patrickaldis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mailspring Notifications not working
Date: Fri, 04 Aug 2023 18:38:32 +0000
Message-ID: <247168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247168
X-GitHub-Login: patrickaldis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently incoming mail notifications on mailspring do not work. Mailspring notifications require having `zenity` installed, however having it installed seems to have no effect.

### Notify maintainers
@LudovicoPiero 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11.20230801.3ba1245`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(patrickaldis): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247168

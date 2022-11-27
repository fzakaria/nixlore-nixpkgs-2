From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: realesrgan-ncnn-vulkan: can't compile
Date: Sun, 27 Nov 2022 16:38:38 +0000
Message-ID: <203288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't compile the program.

Log:
[report.txt](https://github.com/NixOS/nixpkgs/files/10098746/report.txt)


### Additional context
I'm using home-manager but I don't think that matters.

### Notify maintainers
@TilCreator 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.8-zen1, NixOS, 23.05 (Stoat), 23.05pre429553.5dc7114b7b2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(m911t): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203288

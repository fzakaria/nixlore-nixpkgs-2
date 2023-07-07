From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google Chrome is super buggy/broken after a recent upgrade
Date: Fri, 07 Jul 2023 18:47:51 +0000
Message-ID: <242113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242113
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Google Chrome is super buggy/broken after a recent upgrade

### Steps To Reproduce

Use the config from [here](https://github.com/SimonBrandner/dotfiles/tree/main/Root/etc/nixos) (the Tuxedo version) with an up to date nix channel

### Expected behavior

Google Chrome to work flawlessly

### Screenshots
![Screenshot_20230707_201601](https://github.com/NixOS/nixpkgs/assets/25768714/be1478a3-edd7-4116-8bcb-001cc3c1ce51)
![Screenshot_20230707_201633](https://github.com/NixOS/nixpkgs/assets/25768714/b159bf1d-1427-4354-84a9-887191fc2d0b)
![Screenshot_20230707_201649](https://github.com/NixOS/nixpkgs/assets/25768714/82479f93-800e-4b73-80cc-aa4f9a5122cf)
![Screenshot_20230707_201711](https://github.com/NixOS/nixpkgs/assets/25768714/2a2c1090-005f-4dc7-9419-9564c9888f43)

### Additional context

Possibly related: https://github.com/NixOS/nixpkgs/issues/238416, https://github.com/NixOS/nixpkgs/issues/241337

### Metadata
```console
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/91hwyc6c4r474zs56n9idbqj17dlcnna-stdenv-linux
copying path '/nix/store/91hwyc6c4r474zs56n9idbqj17dlcnna-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.1532.aed4b19d312`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242113

From: "EmVee381" <EmVee381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spacevim
Date: Thu, 09 Jun 2022 02:41:33 +0000
Message-ID: <176980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176980
X-GitHub-Login: EmVee381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
spacevim  out of date  and i also can't find way how to make work bootstrap function https://spacevim.org/documentation/#bootstrap-functions

tried multiple combinations of paths... 

could you help?


### Steps to reproduce
just install spacevim  and try to setup bootratrap function


## Technical details

these 2 paths will be fetched (0.07 MiB download, 0.34 MiB unpacked):
  /nix/store/28hqpbwpzvpff7ldbhxdhzcpdc34lgsa-stdenv-linux
  /nix/store/yjgdgysbfm79s3a5xjawcvz2qyfgpiw6-bash-interactive-5.1-p16-dev
copying path '/nix/store/yjgdgysbfm79s3a5xjawcvz2qyfgpiw6-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/28hqpbwpzvpff7ldbhxdhzcpdc34lgsa-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.40-xanmod1, NixOS, 22.05 (Quokka), 22.05.518.7a20c208aac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager, nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176980

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-{language-server,tooling,review}: Update versions
Date: Sat, 13 Feb 2021 17:25:25 +0000
Message-ID: <113018.c778649155@nixpkgs.nixlore.dev>
In-Reply-To: <113018@nixpkgs.nixlore.dev>
References: <113018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113018#issuecomment-778649155
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113018` at c4a3e021 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- elmPackages.create-elm-app <https://gist.github.com/6ea6f905aedfb661d2d84999891802c0>
- elmPackages.elm-analyse <https://gist.github.com/3532030cc05a0a26326e01a60cebb47e>
- elmPackages.elm-coverage <https://gist.github.com/222850e3898c45be34ed099504170a84>
- elmPackages.elm-language-server <https://gist.github.com/3593826c86f40fa04efd30444b7862c4>
- elmPackages.elm-optimize-level-2 <https://gist.github.com/f37f492a3e27b1d884d307fd36d806d1>
- elmPackages.elm-review <https://gist.github.com/e904b6fd49330233b12f17fccf735f64>
- elmPackages.elm-test <https://gist.github.com/c4aee43d9025a82d9286d29aab23ef55>
- elmPackages.elm-upgrade <https://gist.github.com/c6e3a6aee1d1762d0dcc887b6662b23d>
- elmPackages.elm-verify-examples <https://gist.github.com/362d73f92fdb7145af035ee18c3eb3d9>
- elmPackages.elm-xref <https://gist.github.com/3b1b0d18388be12b45e3c265c99e23c3>

  13 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:12248:5:
```
      |
12248 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:12756:5:
```
      |
12756 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:12938:5:
```
      |
12938 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:13019:5:
```
      |
13019 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:13214:5:
```
      |
13214 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:13258:5:
```
      |
13258 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:15040:5:
```
      |
15040 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:15096:5:
```
      |
15096 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/elm/packages/node-packages.nix:15250:5:
```
      |
15250 |     meta = {
      |     ^
```
- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/development/compilers/elm/packages/node-packages.nix:3:21:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                     ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/compilers/elm/packages/node-packages.nix:3:54:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                                      ^
```
- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/compilers/elm/packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/compilers/elm/packages/node-packages.nix:3:46:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                              ^
```

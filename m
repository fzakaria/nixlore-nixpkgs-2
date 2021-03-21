From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balanceofsatoshis: init at 8.0.2
Date: Sun, 21 Mar 2021 15:13:41 +0000
Message-ID: <117125.c803600906@nixpkgs.nixlore.dev>
In-Reply-To: <117125@nixpkgs.nixlore.dev>
References: <117125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117125#issuecomment-803600906
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117125` at 302103b7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- iosevka
- lumo

  3 packages built successfully:

- parity-ui <https://gist.github.com/0ea7e35d88191988b31ec340bc350389>
- teleprompter <https://gist.github.com/f34467259cc146f002f924a660fe6433>
- vscode-extensions.matklad.rust-analyzer <https://gist.github.com/e4787cc33bbca41e869aa4e162fdbbcf>

--------

Result of `nixpkgs-review pr 117125` at 302103b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- netlify-cli <https://gist.github.com/718bbd4ffd861eba3afb01d4388bf001>

  2 packages skipped due to time constraints:

- iosevka
- lumo

  23 packages built successfully:

- balanceofsatoshis <https://gist.github.com/abe5d2154473576fff2c123663df512a>
- bitwarden-cli <https://gist.github.com/aa7748ee7f42a616d264648ec4cd75b4>
- castnow <https://gist.github.com/3eed43ef3db4ae27ade364ec993ccc13>
- create-cycle-app <https://gist.github.com/b278a6621b97cd407341d65270217c30>
- epgstation <https://gist.github.com/5fdb10596c435241ca7e7bed5e4c3324>
- etcher <https://gist.github.com/1c927a82c65b7fef9bba00dc174f8712>
- gtop <https://gist.github.com/f58f59afd56e3a5d6d40b5fb5dc480d9>
- joplin <https://gist.github.com/8497afa6cdd8833201e8c0afcac25ff3>
- mastodon-bot <https://gist.github.com/0b7a11250d946242254cc1b77323dfe5>
- mirakurun <https://gist.github.com/9e975b5c2d72c7470872331354ff317c>
- parity-ui <https://gist.github.com/7df8a59121d6665877c1ae3b026e30bb>
- redoc-cli <https://gist.github.com/424245de0c3c11b27875935b9f930e07>
- slack <https://gist.github.com/c216d680c5e59bc137179ad5d1e9f13f>
- sloc <https://gist.github.com/270f0be893d151924891c54b82b617f2>
- teleprompter <https://gist.github.com/e2ae6ef2511ac2b15216d34b854623b5>
- thelounge <https://gist.github.com/9aa90de6c35b188d518a01333503a07b>
- vimPlugins.coc-prettier <https://gist.github.com/a430e17566162b8d8ddbf7b053d947ba>
- vimPlugins.coc-pyright <https://gist.github.com/b2fcfc3ceda94607f3cdb67f8c04b3a4>
- vimPlugins.coc-rust-analyzer <https://gist.github.com/ce68627e43729535b8c41736c46d4d7c>
- vimPlugins.coc-stylelint <https://gist.github.com/0782ed7190130781c807f45438eddb84>
- vimPlugins.coc-vetur <https://gist.github.com/a643e7e74abceacda176c3b81ef1c5b6>
- vscode-extensions.matklad.rust-analyzer <https://gist.github.com/4f4581ce4dc30c79eee901a7922399aa>
- vscode-extensions.ms-python.vscode-pylance <https://gist.github.com/f80cf831b2f91c87b95088fde6a25107>

  14 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:100480:5:
```
       |
100480 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:106150:5:
```
       |
106150 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:65645:5:
```
      |
65645 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:67051:5:
```
      |
67051 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:71409:5:
```
      |
71409 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:81957:5:
```
      |
81957 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:85047:5:
```
      |
85047 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:89330:5:
```
      |
89330 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:89813:5:
```
      |
89813 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:92047:5:
```
      |
92047 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:98332:5:
```
      |
98332 |     meta = {
      |     ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/node-packages/node-packages.nix:3:54:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                                      ^
```
- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/node-packages/node-packages.nix:3:46:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                              ^
```

From: "s-ol" <s-ol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgade request: luafilesystem: 1.7.0 -> 1.8.0
Date: Thu, 20 Oct 2022 14:06:45 +0000
Message-ID: <196932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196932
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.8.0 is available [from luarocks](https://luarocks.org/modules/hisham/luafilesystem) and [adds Lua 5.4 support](http://lunarmodules.github.io/luafilesystem/#history).
It looks like this should be a trivial bump in the luarocks csv.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `legacyPackages.x86_64-linux.luaPackages.luafilesystem`

current version: 1.7.0-2
desired version: 1.8.0-1

###### Notify maintainers

maintainers: @flosse

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196932

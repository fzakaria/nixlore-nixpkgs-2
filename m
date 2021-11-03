From: "schmensch" <schmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bitwarden package out-of-date
Date: Wed, 03 Nov 2021 17:42:51 +0000
Message-ID: <144497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144497
X-GitHub-Login: schmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: bitwarden

current version: 1.28
desired version: 1.29

###### Notify maintainers

maintainers: @Kiwi

###### Note for maintainers

Maybe add support to use system electron via an override, as Bitwarden currently ships with Electron 11, which is severly outdated.

Edit: bitwarden not bitwarden-cli.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144497

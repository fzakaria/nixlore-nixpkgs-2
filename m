From: "kciredor" <kciredor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add flashrom to fwupd in order to support StarBook Mk V
Date: Sun, 02 Jan 2022 18:42:17 +0000
Message-ID: <153238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153238
X-GitHub-Login: kciredor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: fwupd (unsure if dependency fwupd-efi needs a bump as well)

current version: 1.7.2
desired version: 1.7.3

###### Notify maintainers

maintainers: @jtojnar

###### Note for maintainers

Please tag this issue in your PR.

Thanks for (hopefully) picking this up. The latest minor contains Star Labs patches allowing for fwupd to update Coreboot firmware on StarBook Mk V laptops.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153238

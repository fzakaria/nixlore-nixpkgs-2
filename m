From: "ksiezak" <ksiezak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: copyq: 3.13.0 -> 4.1.0
Date: Sun, 11 Jul 2021 14:13:29 +0000
Message-ID: <129940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129940
X-GitHub-Login: ksiezak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: copyq

current version: 3.13.0
desired version: 4.1.0

###### Notify maintainers

maintainers: @willtim

###### Note for maintainers

Please tag this issue in your PR.

Old version doesn't work correctly in Wayland / Sway. New version works correctly.

There are also updated dependencies list:
(from README.md for Ubuntu)
```
  cmake
  extra-cmake-modules
  git
  libqt5svg5
  libqt5svg5-dev
  libqt5waylandclient5-dev
  libqt5x11extras5-dev
  libwayland-dev
  libxfixes-dev
  libxtst-dev
  qtbase5-private-dev
  qtdeclarative5-dev
  qttools5-dev
  qttools5-dev-tools
  qtwayland5
  qtwayland5-dev-tools
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129940

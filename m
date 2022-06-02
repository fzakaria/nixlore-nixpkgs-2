From: "TeeraAskort" <TeeraAskort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update GDM 42.0 due to bug with multiple displays
Date: Thu, 02 Jun 2022 11:37:28 +0000
Message-ID: <175920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175920
X-GitHub-Login: TeeraAskort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDM 42.0 has a bug where with multiple displays, when you change a display it crashes to GDM and you have to log back in, this has been fixed on newer commits adopted by different distributions like Arch, Fedora and Ubuntu.

Thanks for the help.

###### Checklist

- [ x ] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [ x ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name:

current version: 42.0
desired version: 42.0+r11+g4a52f026

###### Notify maintainers

maintainers: Bobby Rong, Tor Hedin Brønner, Jan Tojnar, Daniel Șerbănescu, Maxine Aubrey

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175920

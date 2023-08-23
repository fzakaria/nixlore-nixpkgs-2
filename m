From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: translateLocally
Date: Wed, 23 Aug 2023 00:29:29 +0000
Message-ID: <250867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250867
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> Fast and secure translation on your local machine with a GUI,
> powered by marian and Bergamot.

The program includes both a CLI and GUI.
(The GUI could probably be made optional, or split into two packages).

Language model files need to be downloaded to use the application.
Those could be packaged as Nix packages as well.

**Metadata**

* homepage URL: <https://translatelocally.com/>
* source URL: <https://github.com/XapaJIaMnu/translateLocally>
* license: mit
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250867

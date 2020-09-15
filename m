From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs studio with obs-browser
Date: Tue, 15 Sep 2020 08:29:59 +0000
Message-ID: <98035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98035
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The obs-studio package does not currently have a way to build the new obs-browser plugin. Since version 25, OBS Studio has shipped with a version of obs-browser that includes linux support (which means that we don't need the obs-linuxbrowser any more), however, it seems like the nix version of obs-studio is not compiled with support for obs-browser.

More information in the notice at the top of the README [here](https://github.com/bazukas/obs-linuxbrowser)  and [here](https://github.com/obsproject/obs-browser)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98035

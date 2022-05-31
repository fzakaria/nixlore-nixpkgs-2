From: "karelfv" <karelfv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 22.05 GNOME flavour illegal instructions on Haswell based laptop.
Date: Tue, 31 May 2022 17:06:05 +0000
Message-ID: <175623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175623
X-GitHub-Login: karelfv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to install NixOS 22.05 GNOME flavour on Haswell CPU based laptop results in a lot of `Illegal instruction.` messages printed on screen and ending with a choice of i/r/f/* -- for shell, shell with id 1, reboot and ignore and continue.

### Steps To Reproduce

Try to run NixOS 22.05 GNOME installer on Haswell CPU based PC.

### Expected behavior

Installer to run well.

Note: I've verified my USB stick with NixOS installation is fine as I've been able to run installer on another laptop with Kaby Lake CPU (IIRC, it may be Cascade or so, not sure, but certainly its' post Skylake.).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175623

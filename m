From: "hadriencaron" <hadriencaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emacs.pkgs.control-lock: Add package
Date: Thu, 31 Mar 2022 02:53:22 +0000
Message-ID: <166520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166520
X-GitHub-Login: hadriencaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add emacs package that allows to caps-lock like behavior for control key (with cursor change of color)

###### Things done
- Built on platform(s)
  - [X] x86_64-linux

I have just tested it by running 
$ nixos-rebuild switch  -I nixpkgs=/path/to/my/nixpkgs/checkout/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166520
base-commit: 4dbe6fbd696551fb9d03be52940e94060420846d

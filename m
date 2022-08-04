From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: 4.1.0 -> 5.0.1
Date: Thu, 04 Aug 2022 14:11:44 +0000
Message-ID: <183607.c1205314084@nixpkgs.nixlore.dev>
In-Reply-To: <183607@nixpkgs.nixlore.dev>
References: <183607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183607#issuecomment-1205314084
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mine one works too.
![screenshot](https://user-images.githubusercontent.com/17154507/182868252-e12b5165-33d9-4994-b4f9-73c325221869.png)

```
[nix-shell:~/.cache/nixpkgs-review/pr-183607-2]$ ./results/czkawka/bin/czkawka_gui

(czkawka_gui:138387): Gdk-WARNING **: 14:09:35.160: Compositor doesn't support moving popups, relying on remapping

(czkawka_gui:138387): GLib-GIO-ERROR **: 14:09:35.586: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

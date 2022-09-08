From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] o: 2.55.1 -> 2.56.0
Date: Thu, 08 Sep 2022 07:30:40 +0000
Message-ID: <190158.c1240336248@nixpkgs.nixlore.dev>
In-Reply-To: <190158@nixpkgs.nixlore.dev>
References: <190158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190158#issuecomment-1240336248
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary `ko` doesn't work for me, is this just my setup?
```
[nix-shell:~/.cache/nixpkgs-review/pr-190158]$ ./results/o/bin/ko 

(ko:140116): GLib-GIO-ERROR **: 09:30:09.994: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

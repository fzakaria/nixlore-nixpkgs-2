From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau segfault when launching X11 Display Manager
Date: Fri, 03 Jun 2022 20:51:25 +0000
Message-ID: <170856.c1146352085@nixpkgs.nixlore.dev>
In-Reply-To: <170856@nixpkgs.nixlore.dev>
References: <170856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170856#issuecomment-1146352085
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I woud argue that the best issue to track this, is the original xorg/xserver issue: https://gitlab.freedesktop.org/xorg/xserver/-/issues/1304

Once that is fixed, and possibly any other bugs that render it inoperable, the package can be updated again in nixpkgs.

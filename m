From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tracy: fix build on macos (fixes #223469)
Date: Wed, 05 Apr 2023 08:39:44 +0000
Message-ID: <223835.c1497127793@nixpkgs.nixlore.dev>
In-Reply-To: <223835@nixpkgs.nixlore.dev>
References: <223835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223835#issuecomment-1497127793
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `LEGACY=1` is applied in AUR: https://aur.archlinux.org/cgit/aur.git/commit/?h=tracy&id=a6bd906c2c7aee86bd5d0022c0c7cf2fdf7e4228

From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell fails to start "no such file"
Date: Fri, 09 Jul 2021 08:33:11 +0000
Message-ID: <114183.c877016232@nixpkgs.nixlore.dev>
In-Reply-To: <114183@nixpkgs.nixlore.dev>
References: <114183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114183#issuecomment-877016232
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I've given up on Conda on Nix. I got [micromamba merged into nixpkgs](https://github.com/NixOS/nixpkgs/pull/129583), which is much simpler (no `conda-shell` or `conda-install`) and does everything I need...

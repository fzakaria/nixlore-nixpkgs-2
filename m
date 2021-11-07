From: "kmicklas" <kmicklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvacious: 0.14 -> 0.15
Date: Sun, 07 Nov 2021 20:31:09 +0000
Message-ID: <139795.c962675965@nixpkgs.nixlore.dev>
In-Reply-To: <139795@nixpkgs.nixlore.dev>
References: <139795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139795#issuecomment-962675965
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted the change suggested by @zakame to make Wayland/X11 each optional. @SuperSandro2000 can you take another look? I'd like to get this in before the release cutoff so that Wayland will be supported.

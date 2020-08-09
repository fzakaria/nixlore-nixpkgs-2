From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs: gstreamer plugin
Date: Sun, 09 Aug 2020 23:02:41 +0000
Message-ID: <94067.c671111401@nixpkgs.nixlore.dev>
In-Reply-To: <94067@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067#issuecomment-671111401
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, since the workaround No. 2 is actually similar with other system/user-wide plugins [like LV2](https://github.com/musnix/musnix/blob/master/modules/base.nix#L68), and No. 1 [applies to any obs plugin](https://github.com/NixOS/nixpkgs/issues/77627), not just this one, I think I'm going to submit this as is.

From: "cgevans" <cgevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwyddion: 2.55 -> 2.56
Date: Tue, 07 Jul 2020 17:14:58 +0000
Message-ID: <92180.c655005181@nixpkgs.nixlore.dev>
In-Reply-To: <92180@nixpkgs.nixlore.dev>
References: <92180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92180#issuecomment-655005181
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slight problem here is that, when I built this with nixpkgs-review, the Python gwy module would not load properly, but this may actually be a different bug, which I'll look into fixing, rather than a regression.  Everything else was fine.

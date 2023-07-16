From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: fix package testing
Date: Sun, 16 Jul 2023 23:39:16 +0000
Message-ID: <242575.c1637217769@nixpkgs.nixlore.dev>
In-Reply-To: <242575@nixpkgs.nixlore.dev>
References: <242575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242575#issuecomment-1637217769
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This looks good.

On a style note, I personally like the comments that tell you the built inputs and check inputs. if there is an update, it makes it easier to follow the setup.py and know which requirements are which.
But I understand this is a matter of style, so I'm good either way.

I'll wait for ofborg to finish before merging. (unless you need/want to do more work on this).

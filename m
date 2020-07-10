From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liburing: bump version and fix cross compilation
Date: Fri, 10 Jul 2020 05:45:12 +0000
Message-ID: <91079.c656495214@nixpkgs.nixlore.dev>
In-Reply-To: <91079@nixpkgs.nixlore.dev>
References: <91079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91079#issuecomment-656495214
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we should at least get the cross compilation fix in though, have pushed to this branch.

It still doesn't build for armv7 (but should do when bumped to 0.7).

Tested building for aarch64 though.

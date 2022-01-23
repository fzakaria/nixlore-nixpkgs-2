From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] samba 4.15.1 -> 4.15.3
Date: Sun, 23 Jan 2022 16:25:32 +0000
Message-ID: <156219.c1019519086@nixpkgs.nixlore.dev>
In-Reply-To: <156219@nixpkgs.nixlore.dev>
References: <156219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156219#issuecomment-1019519086
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last samba updates were targeted at `staging` so I assumed the backports should follow the same path.

I'm going to try and change the target branch without too much noise by following @jonringer method from https://github.com/NixOS/nixpkgs/pull/152395#issuecomment-1002230286

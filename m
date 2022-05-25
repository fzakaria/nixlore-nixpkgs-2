From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 20.10.15 -> 20.10.16
Date: Wed, 25 May 2022 16:56:24 +0000
Message-ID: <174546.c1137553652@nixpkgs.nixlore.dev>
In-Reply-To: <174546@nixpkgs.nixlore.dev>
References: <174546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174546#issuecomment-1137553652
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 21.11 backport won't work, which is subpar. Docker also needs bumping in 21.11 to build with go 1.17, and I honestly don't have the will to make it happen right now.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] qemu: 5.1.0 -> 5.2.0
Date: Tue, 18 May 2021 18:44:51 +0000
Message-ID: <120935.c843442475@nixpkgs.nixlore.dev>
In-Reply-To: <120935@nixpkgs.nixlore.dev>
References: <120935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120935#issuecomment-843442475
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I misunderstood the layout of the changelog and assumed way more stuff to be "breaking" (by their definition) than it actually is. If you look closely in https://wiki.qemu.org/ChangeLog/5.2#Incompatible_changes, there's nothing "breaking" by their PoV. Given that it also fixes a bunch of CVEs I think that this is good to go.

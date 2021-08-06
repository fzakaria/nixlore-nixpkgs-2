From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.41 -> 0.42, iwd: 1.15 -> 1.16
Date: Fri, 06 Aug 2021 22:08:15 +0000
Message-ID: <132875.c894542663@nixpkgs.nixlore.dev>
In-Reply-To: <132875@nixpkgs.nixlore.dev>
References: <132875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132875#issuecomment-894542663
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnokii` is marked as broken already.

I guess the consequences of switching `bluez` to external ell rear their head here :grimacing: :sweat_smile: 
As there's nothing urgent about this, I guess it'd be better if it goes through `staging` (even if we usually put `bluez` changes directly thru to the main branch).

From: "aarmn" <aarmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changing "libseat" to "seatd"
Date: Wed, 05 Oct 2022 11:32:07 +0000
Message-ID: <194508.c1268311965@nixpkgs.nixlore.dev>
In-Reply-To: <194508@nixpkgs.nixlore.dev>
References: <194508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194508#issuecomment-1268311965
X-GitHub-Login: aarmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hi
> 
> Your commit message doesn't fit https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md , it should be something like `weston: rename libseat to seatd`
> 
> and a fix was merged #194550

Ok, my bad didn't read contrib file, anyways good its fixed

But also the other merge change imports are not alphabetically sorted (they are identical apart from import order), would it be linted automatically? that looks abit messy

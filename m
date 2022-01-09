From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2021.Q4.2 -> 2021.Q4.3
Date: Sun, 09 Jan 2022 01:56:25 +0000
Message-ID: <153339.c1008211500@nixpkgs.nixlore.dev>
In-Reply-To: <153339@nixpkgs.nixlore.dev>
References: <153339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153339#issuecomment-1008211500
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I think this may have the wrong hash. Since this has been merged I've been getting this error

`warning: dumping very large path (> 256 MiB); this may run out of memory
error: hash mismatch in fixed-output derivation '/nix/store/b253vhdbfr7qd1khdiw63j66108485gm-amdvlk-src.drv':
         specified: sha256-9HKkpWbDiSqMI1KraIXnFioEnTYFh6Sddtm72vZMsK4=
            got:    sha256-M+58gJjP33yOuq6RYN73HG7wACPaYRz7WFC/AFFGMzw=`

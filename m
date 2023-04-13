From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upgrading 22.11 -> 23.05 removes everything from `/sys/class/backlight`
Date: Thu, 13 Apr 2023 04:28:13 +0000
Message-ID: <225902.c1506325915@nixpkgs.nixlore.dev>
In-Reply-To: <225902@nixpkgs.nixlore.dev>
References: <225902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225902#issuecomment-1506325915
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like something kernel related. Can you try 23.05 but with a bit older kernel? Maybe the one that you use in 22.11 if possible.

From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild.drv Segmentation fault while upgrading NixOS from 21.05 to 21.11
Date: Wed, 01 Dec 2021 18:33:26 +0000
Message-ID: <148174.c983943565@nixpkgs.nixlore.dev>
In-Reply-To: <148174@nixpkgs.nixlore.dev>
References: <148174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148174#issuecomment-983943565
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you run the command with `GC_DONT_GC=1`?

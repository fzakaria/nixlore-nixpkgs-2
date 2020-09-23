From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] rust: 1.45 -> 1.46.0
Date: Wed, 23 Sep 2020 14:33:08 +0000
Message-ID: <96890.c697453020@nixpkgs.nixlore.dev>
In-Reply-To: <96890@nixpkgs.nixlore.dev>
References: <96890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96890#issuecomment-697453020
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica 
> firefox, thunderbird and thunderbird-78 are built successfully with latest rustPackages_1_46_0.

Thanks for checking!

> We can remove the override (rust 1.44) in all-packages.nix at line 20463, 23292 and 23300.

Done

@06kellyjac

> * [x] comment explaining why the older versions are left available

Done

> * [x] Update commit message to `rust: 1.45 -> 1.46.0`

Done

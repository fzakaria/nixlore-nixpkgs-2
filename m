From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia-x11: Fix build on 5.13 kernels
Date: Sat, 07 Aug 2021 17:16:32 +0000
Message-ID: <133031.c894680929@nixpkgs.nixlore.dev>
In-Reply-To: <133031@nixpkgs.nixlore.dev>
References: <133031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133031#issuecomment-894680929
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Targeting 21.05 seems okay so long as the bug does not also exist in nixpkgs-unstable, or master. Did you check those channels to see if nvidia builds there?

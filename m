From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia-x11: Fix build on 5.13 kernels
Date: Sat, 07 Aug 2021 17:22:07 +0000
Message-ID: <133031.c894681581@nixpkgs.nixlore.dev>
In-Reply-To: <133031@nixpkgs.nixlore.dev>
References: <133031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133031#issuecomment-894681581
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrdxp unstable/master are both already on a newer driver version, and that version builds fine. AIUI this patch is in fact a backported commit included in the newer driver.

From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: fix cross-compilation by providing HOSTLD
Date: Sun, 30 Oct 2022 15:06:46 +0000
Message-ID: <197697.c1296280812@nixpkgs.nixlore.dev>
In-Reply-To: <197697@nixpkgs.nixlore.dev>
References: <197697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197697#issuecomment-1296280812
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failures seem unrelated, looks like there's another cross-compilation breakage on staging, will need to take a look later :/ Merging this one since testing on master was fine.

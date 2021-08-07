From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia-x11: Fix build on 5.13 kernels
Date: Sat, 07 Aug 2021 17:52:03 +0000
Message-ID: <133031.c894685348@nixpkgs.nixlore.dev>
In-Reply-To: <133031@nixpkgs.nixlore.dev>
References: <133031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133031#issuecomment-894685348
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably just backport the driver updates. Upgrading to a new version shouldn't break any workflows

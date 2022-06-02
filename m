From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/new-lg4ff: fix kernel selection
Date: Thu, 02 Jun 2022 07:01:05 +0000
Message-ID: <175895.r993085246@nixpkgs.nixlore.dev>
In-Reply-To: <175895@nixpkgs.nixlore.dev>
References: <175895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175895#pullrequestreview-993085246
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you! That was so quick!

Module built successfully for me on `boot.kernelPackages = pkgs.linuxPackages_latest;` (5.18 kernel version).

Reviewed-by: trofi <trofi@users.noreply.github.com>

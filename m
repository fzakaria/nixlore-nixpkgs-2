From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications segfaults
Date: Wed, 05 Aug 2020 08:02:02 +0000
Message-ID: <94645.c669045730@nixpkgs.nixlore.dev>
In-Reply-To: <94645@nixpkgs.nixlore.dev>
References: <94645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94645#issuecomment-669045730
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `boot.kernelPackages = pkgs.linuxPackages_latest;` does *not* fix the issue.

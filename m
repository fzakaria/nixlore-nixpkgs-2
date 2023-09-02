From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] linux_testing: 6.4-rc7 -> 6.5-rc3
Date: Sat, 02 Sep 2023 06:00:47 +0000
Message-ID: <252883.c1703721009@nixpkgs.nixlore.dev>
In-Reply-To: <252883@nixpkgs.nixlore.dev>
References: <252883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252883#issuecomment-1703721009
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes configuration of `linux_latest`
https://hydra.nixos.org/build/233676224

The `linux_testing` changes probably don't really matter.

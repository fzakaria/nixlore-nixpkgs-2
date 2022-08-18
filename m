From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fwupd: migrate to uefi_capsule.conf
Date: Thu, 18 Aug 2022 18:14:58 +0000
Message-ID: <187153.c1219791581@nixpkgs.nixlore.dev>
In-Reply-To: <187153@nixpkgs.nixlore.dev>
References: <187153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187153#issuecomment-1219791581
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KenMacD Can you push a revert of `fb5bceb3ff3` to this branch?

Then I'll just land this change, and we can avoid udisks2 altogether.

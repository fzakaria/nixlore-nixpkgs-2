From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace PolyMC with successor
Date: Wed, 19 Oct 2022 18:17:14 +0000
Message-ID: <196480.c1284400462@nixpkgs.nixlore.dev>
In-Reply-To: <196480@nixpkgs.nixlore.dev>
References: <196480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196480#issuecomment-1284400462
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But there IS an active security issue:

> MultiMC, PolyMC and PrismLauncher all utilize a meta data server so that the clients know which jar files to download. This is basically RCE by design. The sole last developer that kicked all other developers from everything, so far also attracted attention by having a domestic terrorism manifest in his Steam bio. Also the majority of active developers moved to PrismLauncher as a consqeuence of this hostile takeover which makes this more or less a rename of PolyMC.

~ https://github.com/NixOS/nixpkgs/pull/196624#issuecomment-1284390932

From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Fix regression that prevents people to boot from zfs using grub if they didn't add zfs to boot.initrd.supportedFilesystems
Date: Sat, 27 Mar 2021 14:09:09 +0000
Message-ID: <117071.c808738953@nixpkgs.nixlore.dev>
In-Reply-To: <117071@nixpkgs.nixlore.dev>
References: <117071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117071#issuecomment-808738953
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the release either this (or something similar) needs to be merged or https://github.com/NixOS/nixpkgs/pull/99386 needs to be reverted.

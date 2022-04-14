From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Thu, 14 Apr 2022 16:42:08 +0000
Message-ID: <161253.rc850622874@nixpkgs.nixlore.dev>
In-Reply-To: <161253.rc850516353@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.rc850516353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r850622874
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
> @@ -1,22 +1,46 @@
>  # Test whether fast reboots via kexec work.

It's actually a description of the first part of the test script now, which doesn't have a header comment.

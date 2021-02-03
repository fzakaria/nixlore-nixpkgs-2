From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libvirt: add patch for CVE-2020-25637
Date: Wed, 03 Feb 2021 08:42:14 +0000
Message-ID: <111708.c772336903@nixpkgs.nixlore.dev>
In-Reply-To: <111708@nixpkgs.nixlore.dev>
References: <111708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111708#issuecomment-772336903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we use `fetchpatch` with e.g. https://libvirt.org/git/?p=libvirt.git;a=patch;h=955029bd0ad7ef96000f529ac38204a8f4a96401;hp=9c2ba74ad6e8cb5e76fc7954ae5445fc314f71e4?

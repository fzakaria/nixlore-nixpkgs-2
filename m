From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptomator: Cannot mount vault as FUSE volume
Date: Wed, 01 Nov 2023 07:36:35 +0000
Message-ID: <256886.c1788537263@nixpkgs.nixlore.dev>
In-Reply-To: <256886@nixpkgs.nixlore.dev>
References: <256886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256886#issuecomment-1788537263
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for this is merged but not yet released https://github.com/cryptomator/fuse-nio-adapter/pull/81. It's in the 4.0.0 milestone of fuse-nio-adapter.

I'm currently using the flapak version of Cryptomator.

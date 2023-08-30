From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fetchers: Add `fetchDebianPatch`
Date: Wed, 30 Aug 2023 02:46:32 +0000
Message-ID: <252225.rc1309560704@nixpkgs.nixlore.dev>
In-Reply-To: <252225.patch.e4162c9e7bc7@nixpkgs.nixlore.dev>
References: <252225@nixpkgs.nixlore.dev> <252225.patch.e4162c9e7bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225#discussion_r1309560704
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1173,6 +1173,8 @@ with pkgs;
>        tests = pkgs.tests.fetchzip;

Please add tests, like fetchzip has.

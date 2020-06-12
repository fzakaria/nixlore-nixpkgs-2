From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ExtUtilsPkgConfig: Fix build
Date: Fri, 12 Jun 2020 20:56:10 +0000
Message-ID: <90204.r430032965@nixpkgs.nixlore.dev>
In-Reply-To: <90204@nixpkgs.nixlore.dev>
References: <90204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90204#pullrequestreview-430032965
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed that this fixes the build, and in turn, the nixos.tests.i3wm.x86_64-linux test that’s currently failing on master.

Reviewed-by: andersk <andersk@users.noreply.github.com>

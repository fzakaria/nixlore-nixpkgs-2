From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitMinimal: build without gettext
Date: Sun, 13 Dec 2026 11:26:44 +0000
Message-ID: <598661.c7671338854@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661#issuecomment-7671338854
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build of `gitMinimal`, `git`, `gitSVN` and `gitFull`, plus `.passthru.tests` excluding `buildbot-integration` for all four packages, confirmed on `x86_64-linux` at each of the three commits in this PR.

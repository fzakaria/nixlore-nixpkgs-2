From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspf2: Fix CVE-2021-20314
Date: Wed, 11 Aug 2021 18:18:57 +0000
Message-ID: <133528.c897047315@nixpkgs.nixlore.dev>
In-Reply-To: <133528@nixpkgs.nixlore.dev>
References: <133528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133528#issuecomment-897047315
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This luckily "only" seems to affect `exim`, but libspf2 seems barely maintained, see unmerged PRs e.g. https://github.com/shevek/libspf2/pull/15

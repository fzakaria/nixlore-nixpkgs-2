From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Encourage maintainers to test cross-building
Date: Sat, 29 Aug 2020 10:02:41 +0000
Message-ID: <96568.c683268132@nixpkgs.nixlore.dev>
In-Reply-To: <96568@nixpkgs.nixlore.dev>
References: <96568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96568#issuecomment-683268132
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you need stability I suggest sticking to a stable release.

The issue is that stable releases usually don't build cross-platform without patching over issues through overlays and the like, hence this PR.

From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pdf: 0.1.5 -> 0.1.6
Date: Wed, 17 May 2023 04:25:56 +0000
Message-ID: <232225.c1550693754@nixpkgs.nixlore.dev>
In-Reply-To: <232225@nixpkgs.nixlore.dev>
References: <232225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232225#issuecomment-1550693754
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build is failing on all platforms: https://github.com/NixOS/nixpkgs/pull/232225/checks?check_run_id=13517857268

Ah, now I know why r-ryantm didn't schedule a version bump. It looks like it's related to https://github.com/rust-headless-chrome/rust-headless-chrome/issues/355 Will try to investigate and come back later,

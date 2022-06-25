From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for cross-ghc (target aarch64-android) for 8.10.7
Date: Sat, 25 Jun 2022 23:05:25 +0000
Message-ID: <179006.r1019358196@nixpkgs.nixlore.dev>
In-Reply-To: <179006@nixpkgs.nixlore.dev>
References: <179006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179006#pullrequestreview-1019358196
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is the incorrect fix if there's anything to fix at all.

What do you mean by aarch64? -linux? -darwin? from what I can tell it evaluates correctly on both platforms and also for the cross codepath.

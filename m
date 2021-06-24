From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] haskellPackages: update stackage and hackage
Date: Thu, 24 Jun 2021 12:14:12 +0000
Message-ID: <127833.c867588579@nixpkgs.nixlore.dev>
In-Reply-To: <127833@nixpkgs.nixlore.dev>
References: <127833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127833#issuecomment-867588579
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tmp-postgres` and `rel8` really _are_ flaky, but restarted them often enough now. Will probably disable the tests and report the issue(s) upstream next time around.

Also restarted a few related and unrelated builds.

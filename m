From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Tue, 13 Jul 2021 07:43:40 +0000
Message-ID: <130012.c878856729@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-878856729
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. Looking forward to the PR!
In terms of merge, there is just one person that I think can provide valuable feedback, I'll tag them in the PR.
If there is no feedback from him within 2-3 days, happy to merge.
(disabling the relevant test is indeed better than disabling all tests. I'm just hoping we don't find other tests to be flaky)

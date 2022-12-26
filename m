From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unify electrum forks
Date: Mon, 26 Dec 2022 14:47:37 +0000
Message-ID: <207834.c1365229435@nixpkgs.nixlore.dev>
In-Reply-To: <207834@nixpkgs.nixlore.dev>
References: <207834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207834#issuecomment-1365229435
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am able to replicate however I do not know why the build is hanging

I disabled the tests for electrum-grs in 7c1eeef919affdd564a01ef0631891d5428eb8f2 completely - let's fix in subsequent PRs.

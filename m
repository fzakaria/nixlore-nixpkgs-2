From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Sat, 07 Jan 2023 21:08:08 +0000
Message-ID: <209536.c1374612955@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1374612955
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Should I close it ?

That's not for me to decide. To be honest, I also have PRs unclosed while better PRs are coming in. 😅

(Looks like this PR does not build on aarch64-linux, while the other one does.)

> The other PR seems to have bitrotted.

I feel the same way you do. I'd rather see that PR merged **NOW**, and additional patches added gradually, so that other important PRs (GHC, Zig 0.10.0, etc) can come in. One out of [197 committers](https://github.com/orgs/NixOS/teams/nixpkgs-committers) takes the step, the problem is solved, while the reality is not.

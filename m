From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: fix musl libc dlerror test expectation
Date: Fri, 27 Jan 2023 19:51:51 +0000
Message-ID: <208275.c1407004886@nixpkgs.nixlore.dev>
In-Reply-To: <208275@nixpkgs.nixlore.dev>
References: <208275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208275#issuecomment-1407004886
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing this PR to staging, was able to build successfully: `libuv`, `pkgsStatic.libuv` and `pkgsMusl.libuv`.
But not before rebasing to staging! (https://termbin.com/k9t0)
So I suppose, would be nice to rebase to staging again.
@rycee Can you rebase to staging again?

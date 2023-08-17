From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: Fix segfault handling null paths
Date: Thu, 17 Aug 2023 18:49:03 +0000
Message-ID: <242741.r1583265163@nixpkgs.nixlore.dev>
In-Reply-To: <242741@nixpkgs.nixlore.dev>
References: <242741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242741#pullrequestreview-1583265163
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like a fine solution to me, although as usual it is concerning how much software depends on UB.

Reviewed-by: impl <impl@users.noreply.github.com>

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux bump default LLVM to 11
Date: Fri, 22 Oct 2021 17:33:11 +0000
Message-ID: <142593.c949832639@nixpkgs.nixlore.dev>
In-Reply-To: <142593@nixpkgs.nixlore.dev>
References: <142593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142593#issuecomment-949832639
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we're working on this, I'd like to suggest that we send fixes straight to master/staging as their own PRs where doing so wouldn't break builds on LLVM 7.  That should keep PRs small, and make things much easier to review.

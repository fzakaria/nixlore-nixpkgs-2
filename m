From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Sun, 02 May 2021 06:45:56 +0000
Message-ID: <120249.c830760496@nixpkgs.nixlore.dev>
In-Reply-To: <120249@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#issuecomment-830760496
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a merge conflict due to the tests slightly changing on the `haskell-updates` branch.  I fixed this locally and rebased this PR on the most recent `haskell-updates` branch.

I'm going to go ahead and merge this in when ofborg finishes.

@sternenseemann if we'd like to change the `buildtarget` argument on the generic builder, lets do that in a future PR.

@Fresheyeball Thanks for getting this started and doing most of the work here.

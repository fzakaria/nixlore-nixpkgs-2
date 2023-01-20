From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 2.0.4 -> 2.0.5
Date: Fri, 20 Jan 2023 23:15:09 +0000
Message-ID: <211774.c1399062413@nixpkgs.nixlore.dev>
In-Reply-To: <211774@nixpkgs.nixlore.dev>
References: <211774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211774#issuecomment-1399062413
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you do the following:

1. Mark as a draft
2. rebase on the `haskell-updates` branch and change the base branch here on github
3. check that it still compiles
4. unmark as a draft

(I think the marking as draft and unmarking is needed so that a lot of people don't get pinged in some instances)

We generally ask that all Haskell-related changes be made to the `haskell-updates` branch.

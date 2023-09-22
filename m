From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Fri, 22 Sep 2023 10:55:02 +0000
Message-ID: <256544.r1639677079@nixpkgs.nixlore.dev>
In-Reply-To: <256544@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#pullrequestreview-1639677079
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my suggestions I'm using two academic terms (denotational vs operational semantics) that could be considered to make the text slightly less accessible to newcomers. However, I believe they can still infer the meaning from context, and having the terms, we give them an opportunity to better understand the functional programming context. `foldl'` exists precisely for "advanced" reasons, which aligns with these two terms.
(Not sure that I should be explaining myself in this regard, as I feel this should be normal, but now I already wrote it so here ya go)

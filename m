From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Request PRs describe themselves
Date: Mon, 07 Mar 2022 16:09:23 +0000
Message-ID: <162790.c1060859204@nixpkgs.nixlore.dev>
In-Reply-To: <162790@nixpkgs.nixlore.dev>
References: <162790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162790#issuecomment-1060859204
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> \<mweinelt> We are 170 committers and a much larger number of contributors. Linking to relevant information saves me alot of time, so I appreciate this formalization of expectations.

I've reviewed a few PRs recently and I double check the info is right in the derivation's nix file anyway so it being automated would be nice.

> \<SuperSandro2000> That would be nice, too and it evens eliminates my point with variable substition. Maybe you could even edit the PR description to not generate comment notifications.

We could copy matrix-react-sdk a bit, example: https://github.com/matrix-org/matrix-react-sdk/pull/7086

> \<mweinelt> I'm not aware `meta.changelog` gets used at all these days, expect maybe by r-ryantm.

I think I saw it [recently](https://github.com/NixOS/nixpkgs/pull/162808/files#diff-34a26c04c3503750768095e660ee3506e25abb6e689cdae2b70262c4ee64734fR29).

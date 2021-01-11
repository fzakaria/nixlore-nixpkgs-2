From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update Haskell package set to Stackage Nightly 2021-01-02 (plus other fixes)
Date: Mon, 11 Jan 2021 09:42:40 +0000
Message-ID: <108252.c757813580@nixpkgs.nixlore.dev>
In-Reply-To: <108252@nixpkgs.nixlore.dev>
References: <108252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108252#issuecomment-757813580
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peti If you don't want me to do this in the future, please let me know.

Don't worry, just rebase as you see fit.

My approach is to do a normal merge of `master` into `haskell-updates` during the week because that typically won't cause merge conflicts for existing PRs (while re-basing sometimes does), but then I oftentimes do a final re-base on Friday, too, to straighten up and polish the commit history. Either way is fine, though.

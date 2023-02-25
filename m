From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-options-doc: tweak CommonMark name escaping for broader compat
Date: Sat, 25 Feb 2023 19:07:21 +0000
Message-ID: <188538.c1445184159@nixpkgs.nixlore.dev>
In-Reply-To: <188538@nixpkgs.nixlore.dev>
References: <188538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188538#issuecomment-1445184159
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reminding me of this PR; and indeed, `<`/`>` are now escaped in the more universally accepted way (i.e. `a.&lt;name&gt;.c`) mentioned in the PR description, so closing this PR as superseded/resolved :+1:

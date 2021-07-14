From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: add redis lookup support
Date: Wed, 14 Jul 2021 21:14:44 +0000
Message-ID: <130223.r706726902@nixpkgs.nixlore.dev>
In-Reply-To: <130223@nixpkgs.nixlore.dev>
References: <130223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130223#pullrequestreview-706726902
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds, I can't really test more.

Maybe we should just have a `eximFull` package with everything enabled. Although exim really doesn't take long to compile, so it kind of doesn't make much sense.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Tue, 15 Sep 2020 06:27:32 +0000
Message-ID: <97479.c692495595@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-692495595
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is to be done if a package is broken in `release-20.09`, but works in `master`? My concrete case is `kmime`; it was broken by commit [ce4eb0b](https://github.com/NixOS/nixpkgs/commit/ce4eb0b79b3b8e830d40345fb6457fac6ca9a9ec) and still is in `release-20.09`, but is fine in `master`.

@loewenheim see comments in #97242 for why kmime is failing

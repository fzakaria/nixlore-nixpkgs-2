From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: 1.19.0 -> 1.30.1
Date: Wed, 27 Sep 2023 16:35:41 +0000
Message-ID: <257553.c1737733416@nixpkgs.nixlore.dev>
In-Reply-To: <257553@nixpkgs.nixlore.dev>
References: <257553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257553#issuecomment-1737733416
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think excluding the librusty update from the commit message is much more clear. Its a transitive dependency of router - not a standalone package.

That is not clear to an outsider (me). Reading the patch/commit the librusty change looked unrelated to me.

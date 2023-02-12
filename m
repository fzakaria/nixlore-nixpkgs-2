From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: etlegacy
Date: Sun, 12 Feb 2023 03:18:48 +0000
Message-ID: <101187.c1426932075@nixpkgs.nixlore.dev>
In-Reply-To: <101187@nixpkgs.nixlore.dev>
References: <101187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101187#issuecomment-1426932075
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adaptation of @BrechtSerckx's gist is working for me. It's currently for the 32-bit Linux version only, so produces a package `etlegacy-i386`.

There is an option to use the mod libs built by the ET Legacy project (CI pipeline) or compile them locally.

https://gist.github.com/ashleyghooper/740f1c90cf69e6059b6fe0f650a424a6

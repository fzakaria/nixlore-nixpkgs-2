From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duktape: force link shared library against libm
Date: Fri, 22 Jul 2022 09:23:13 +0000
Message-ID: <182430.c1192368483@nixpkgs.nixlore.dev>
In-Reply-To: <182430@nixpkgs.nixlore.dev>
References: <182430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182430#issuecomment-1192368483
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also fetch the patch and filter out the other files. `fetchpatch` supports that, but I always forget how exactly to do that.

Either way, sorry for breaking this and thanks for fixing it.

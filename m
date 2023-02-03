From: "sylvorg" <sylvorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: cannot coerce a set to a string` when using `makePythonPath` on packages from the `unstable` or `master` channels
Date: Fri, 03 Feb 2023 21:23:11 +0000
Message-ID: <214264.c1416417140@nixpkgs.nixlore.dev>
In-Reply-To: <214264@nixpkgs.nixlore.dev>
References: <214264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214264#issuecomment-1416417140
X-GitHub-Login: sylvorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Overriding the `22.11` channel's `callPackage` and `makePythonPath` from `unstable` did not help, unfortunately; I ended up switching entirely to the `unstable` channel. Thanks either way!

Also, whoops; second account. My bad! 😅

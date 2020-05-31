From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13: The lapackProvider couldn't link liblapack.so
Date: Sun, 31 May 2020 10:30:46 +0000
Message-ID: <89155.c636452229@nixpkgs.nixlore.dev>
In-Reply-To: <89155@nixpkgs.nixlore.dev>
References: <89155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89155#issuecomment-636452229
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I passed the compiling too.  thanks for helping.
maybe we can disable the `checkTarget` by default.  No binary cache at here. nobody wants to build it to spend 30mins.

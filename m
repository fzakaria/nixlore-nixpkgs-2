From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing `steam` on 21.05 results in getting a `package is broken` message
Date: Sun, 17 Apr 2022 22:49:58 +0000
Message-ID: <148628.c1100962087@nixpkgs.nixlore.dev>
In-Reply-To: <148628@nixpkgs.nixlore.dev>
References: <148628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148628#issuecomment-1100962087
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it was broken is probably because of `nativeOnly`.
Now it's not an option anymore, if that was the case then this can be closed.

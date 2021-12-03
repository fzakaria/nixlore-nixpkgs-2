From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.56.1 -> 1.57.0
Date: Fri, 03 Dec 2021 11:40:25 +0000
Message-ID: <148358.c985450668@nixpkgs.nixlore.dev>
In-Reply-To: <148358@nixpkgs.nixlore.dev>
References: <148358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148358#issuecomment-985450668
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I searched for `error:` thinking it was a compile error, I think this is just a flakey test.

My pro tip is to search for "builder for", since Nix will always output that just after a derivation fails. :)

From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] R: 4.2.2 -> 4.2.3
Date: Sat, 25 Mar 2023 03:27:50 +0000
Message-ID: <221546.c1483704377@nixpkgs.nixlore.dev>
In-Reply-To: <221546@nixpkgs.nixlore.dev>
References: <221546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221546#issuecomment-1483704377
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did give that some thought, the packages shouldn't change much as they
are mostly just compiling the deps we have in nixpkgs, so I think they
should be fairly maintainable. We can reassess in future if this turns
out to be too difficult to maintain.

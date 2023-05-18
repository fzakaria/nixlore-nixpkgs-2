From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Thu, 18 May 2023 21:21:35 +0000
Message-ID: <230870.c1553661455@nixpkgs.nixlore.dev>
In-Reply-To: <230870@nixpkgs.nixlore.dev>
References: <230870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230870#issuecomment-1553661455
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably a better solution than manual hacks like #196564.

Yes, we might want to revert things like that as a part of PR with a global fix.

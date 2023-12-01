From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxd: reduce closure size by splitting it into it's own output
Date: Fri, 01 Dec 2023 20:38:34 +0000
Message-ID: <254766.c1836745736@nixpkgs.nixlore.dev>
In-Reply-To: <254766@nixpkgs.nixlore.dev>
References: <254766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254766#issuecomment-1836745736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe add a stub that errors with a message to use the xxd package

I can't recall that we have prior art of this and worst case it will trick peoples complicated setups into that xxd exists even if it doesn't. So before people start to bikesheed around this: no



> Needs a release note

Sure

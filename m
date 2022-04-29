From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzsz: support cross compile
Date: Fri, 29 Apr 2022 06:04:59 +0000
Message-ID: <170852.c1112905476@nixpkgs.nixlore.dev>
In-Reply-To: <170852@nixpkgs.nixlore.dev>
References: <170852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170852#issuecomment-1112905476
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be solved with makeFlags?

Not that I can see. I'm far from an expert on autotools, though. It's defined in the Makefile.in, and I don't know how that can be overridden with a make or configure flag.

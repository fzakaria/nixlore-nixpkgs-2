From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: enable AOT native-comp for emacs lisp
Date: Tue, 04 Oct 2022 01:37:51 +0000
Message-ID: <194281.c1266288485@nixpkgs.nixlore.dev>
In-Reply-To: <194281@nixpkgs.nixlore.dev>
References: <194281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194281#issuecomment-1266288485
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sense, but any chance we can move this out into a separate hook and just call that? I’m sure there are other emacs packages that would benefit from this.

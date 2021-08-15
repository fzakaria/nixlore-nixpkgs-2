From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Sun, 15 Aug 2021 16:08:54 +0000
Message-ID: <133350.r730201494@nixpkgs.nixlore.dev>
In-Reply-To: <133350@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#pullrequestreview-730201494
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is great!  I have a handful of pkgs dowloading src files where the URL does not have the extension and hack around it on a per-pkg manual basis these days with postFetch hooks.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>

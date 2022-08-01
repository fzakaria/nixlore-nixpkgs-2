From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix sparse checkout
Date: Mon, 01 Aug 2022 14:21:10 +0000
Message-ID: <183189.c1201272339@nixpkgs.nixlore.dev>
In-Reply-To: <183189@nixpkgs.nixlore.dev>
References: <183189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183189#issuecomment-1201272339
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say it's a good opportunity to switch over to cone mode too though.

We absolutely can take this opportunity to do so, due to the amount of packages that use it (which, at the time of writing, is three).

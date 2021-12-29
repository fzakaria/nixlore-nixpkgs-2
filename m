From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spike: do not re-evaluate nixpkgs
Date: Wed, 29 Dec 2021 17:31:15 +0000
Message-ID: <152580.c1002702109@nixpkgs.nixlore.dev>
In-Reply-To: <152580@nixpkgs.nixlore.dev>
References: <152580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152580#issuecomment-1002702109
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It seems to work now.

We'll see how the reviewers feel about using `pkgsCross` in package definitions like this.

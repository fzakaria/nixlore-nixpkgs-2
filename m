From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-c-common: 0.4.64 -> 0.5.2, unmark musl broken, enable tests
Date: Fri, 05 Mar 2021 08:07:49 +0000
Message-ID: <115157.c791240515@nixpkgs.nixlore.dev>
In-Reply-To: <115157@nixpkgs.nixlore.dev>
References: <115157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115157#issuecomment-791240515
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah nevermind. Looks like hydra is lagging pretty far behind so the ghc build failed on my local system. This is probably fine, but I'll keep it a draft until I can verify it doesn't break stuff on darwin.

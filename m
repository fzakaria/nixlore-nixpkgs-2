From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq-core: 1.1.0 -> 1.2.0
Date: Mon, 07 Aug 2023 19:54:38 +0000
Message-ID: <244788.c1668487947@nixpkgs.nixlore.dev>
In-Reply-To: <244788@nixpkgs.nixlore.dev>
References: <244788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244788#issuecomment-1668487947
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the sympy update, this is broken in staging-next now. Do you mind if I cherry-pick the disabled test part to fix the issue in the meantime?

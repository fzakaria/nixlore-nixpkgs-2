From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.jaxopt: 0.5.5 -> 0.8.1
Date: Wed, 11 Oct 2023 19:24:09 +0000
Message-ID: <260359.c1758386852@nixpkgs.nixlore.dev>
In-Reply-To: <260359@nixpkgs.nixlore.dev>
References: <260359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260359#issuecomment-1758386852
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` succeeds for me, unclear why some builds are being terminated for @anthonyroussel.

Looks like bambi, blackjax and jaxopt builds are failing on my laptop because of out-of-memory errors. I will run the nixpkgs-review-checks again

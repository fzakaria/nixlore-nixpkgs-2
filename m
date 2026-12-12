From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.openexr: fix build
Date: Sat, 12 Dec 2026 20:47:31 +0000
Message-ID: <601430.r6315317661@nixpkgs.nixlore.dev>
In-Reply-To: <601430@nixpkgs.nixlore.dev>
References: <601430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601430#pullrequestreview-6315317661
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212204731.RE8xRb2mWg85zAFUKYmKR-Kgi7wq1m4nHJSkwtlVqgw@z>

`pythonRelaxDeps` doesn't work for build time dependencies. Change LGTM apart from the comment.

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rapidfuzz: make numpy optional
Date: Sat, 30 Sep 2023 11:02:17 +0000
Message-ID: <258152.c1741741074@nixpkgs.nixlore.dev>
In-Reply-To: <258152@nixpkgs.nixlore.dev>
References: <258152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258152#issuecomment-1741741074
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw. once ofborg is finished evaluating, you can run nix-review without having to do the evaluation locally as it will use the textfile produced by ofborg. This should fix the memory issues.

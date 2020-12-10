From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: use nixpkgs' fmt instead of bundled one
Date: Thu, 10 Dec 2020 09:07:16 +0000
Message-ID: <106480.c742385248@nixpkgs.nixlore.dev>
In-Reply-To: <106480@nixpkgs.nixlore.dev>
References: <106480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106480#issuecomment-742385248
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think I have the processing power to test and build all of them. But seems like it's mostly a matter of adding fmt to the buildInputs (instead of using the one from spdlog)

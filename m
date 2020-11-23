From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest-testmon: 1.0.2 -> 1.0.3"
Date: Mon, 23 Nov 2020 08:47:04 +0000
Message-ID: <103958.c732016684@nixpkgs.nixlore.dev>
In-Reply-To: <103958@nixpkgs.nixlore.dev>
References: <103958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103958#issuecomment-732016684
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's likely the version update will occur again soon. A potentially better fix here would be to fetch the sources from GitHub, so they match with the tests.

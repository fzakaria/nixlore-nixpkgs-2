From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: add option to install Vencord
Date: Mon, 08 May 2023 05:49:30 +0000
Message-ID: <229173.r1416150638@nixpkgs.nixlore.dev>
In-Reply-To: <229173@nixpkgs.nixlore.dev>
References: <229173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229173#pullrequestreview-1416150638
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall, great PR! Everything seems to be working on my machine.
Just a couple nitpicks about commits:
- To my knowledge, adding yourself as a maintainer to a package should be done as their own commits.
- It might be a good idea to separate the refactoring of webcord-vencord into its own commit, though that I'm unsure about. It would definitely be a good idea to explain in the commit message why things were moved around, though.

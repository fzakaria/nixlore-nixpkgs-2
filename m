From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] opencv3,opencv4: disable some unnecessary vendoring on Darwin
Date: Sat, 30 Sep 2023 15:27:08 +0000
Message-ID: <257726.c1741789748@nixpkgs.nixlore.dev>
In-Reply-To: <257726@nixpkgs.nixlore.dev>
References: <257726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257726#issuecomment-1741789748
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No word from the maintainers about this. I can't test it either. Since the alternative is marking it as insecure via knownVulnerabilities, I'll take the bet and merge this backport instead.

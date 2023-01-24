From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: make bazel explicit
Date: Tue, 24 Jan 2023 09:12:33 +0000
Message-ID: <210269.c1401599559@nixpkgs.nixlore.dev>
In-Reply-To: <210269@nixpkgs.nixlore.dev>
References: <210269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210269#issuecomment-1401599559
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hashes look good now since they were fixed on master, there's some eval issues but those are present on master too, and the build was ok before the rebase so it should be good. Going to go ahead and merge this since it's been open for a while, hopefully everyone had a chance to see it and raise any issues they had, if not we can always revert it.

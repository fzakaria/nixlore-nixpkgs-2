From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopep8: patch for pycodestyle-2.10.0
Date: Tue, 13 Dec 2022 11:05:47 +0000
Message-ID: <205803.c1348198154@nixpkgs.nixlore.dev>
In-Reply-To: <205803@nixpkgs.nixlore.dev>
References: <205803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205803#issuecomment-1348198154
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a Question from my side: Do we also need a backport for that? There is also autopep8  in v2.0.0 for pythonPackages310 in 22.11 and at least one machine, which should be on that is failing on building autopep with the same error as in the gist as far as i can tell.

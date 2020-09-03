From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: mention sorting attribute names
Date: Thu, 03 Sep 2020 19:29:16 +0000
Message-ID: <96877.c686710707@nixpkgs.nixlore.dev>
In-Reply-To: <96877@nixpkgs.nixlore.dev>
References: <96877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96877#issuecomment-686710707
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I asked about the sorting itself. The entire "where do I place my attribute"-thing wouldn't be necessary without it.

I'm not sure I understand, I sorted all of `python-packages.nix` in https://github.com/NixOS/nixpkgs/pull/96850. This PR is just making it "more official" that the expected behavior is have new additions also be sorted.

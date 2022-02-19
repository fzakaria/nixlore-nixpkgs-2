From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: add patch for Python 3.10 support
Date: Sat, 19 Feb 2022 21:16:07 +0000
Message-ID: <155384.c1046104458@nixpkgs.nixlore.dev>
In-Reply-To: <155384@nixpkgs.nixlore.dev>
References: <155384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155384#issuecomment-1046104458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually build this PR before and something else in the dependency chain of rust is broken....

Edit: yeah, broken by #160826. Just going a head and merging this since I am sure it works.

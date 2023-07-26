From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: splice python within python3Packages.callPackage
Date: Wed, 26 Jul 2023 07:13:03 +0000
Message-ID: <245475.r1546978850@nixpkgs.nixlore.dev>
In-Reply-To: <245475@nixpkgs.nixlore.dev>
References: <245475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245475#pullrequestreview-1546978850
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Er... splicing, python, and setup-hooks are probably my three least-favorite subjects :smile:

I will be honest, I don't fully understand this, mainly because I have actively avoided learning anything about our Python infrastructure.  But I think the intersection of people with deep understanding of both nixpkgs cross-compilation *and* python is basically the singleton set containing this PR's author, so I did my best.

I don't see anything awful in here, and it's a zero-rebuild PR so if it breaks stuff people can throw :hankey: at me and we'll just fix it when the time comes.

Reviewed-by: ghost <ghost@users.noreply.github.com>

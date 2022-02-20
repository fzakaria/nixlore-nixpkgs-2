From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.4.4 -> 2.4.5
Date: Sun, 20 Feb 2022 00:45:20 +0000
Message-ID: <160826.c1046133421@nixpkgs.nixlore.dev>
In-Reply-To: <160826@nixpkgs.nixlore.dev>
References: <160826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160826#issuecomment-1046133421
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mental note: this is the sort of case where adding `perlPackages.XMLParser` to `expat`'s `passthru.tests` would help us make sure it gets tested next time.

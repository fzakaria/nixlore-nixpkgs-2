From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3packages.sip: 4.19.24 -> 5.5.0.dev2010041444
Date: Wed, 30 Dec 2020 19:01:05 +0000
Message-ID: <100129.c752725067@nixpkgs.nixlore.dev>
In-Reply-To: <100129@nixpkgs.nixlore.dev>
References: <100129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100129#issuecomment-752725067
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh  What's the state of this?

sip5 is required to build calibre5. You can check [this branch](https://github.com/ento/nixpkgs/commits/calibre5-pyqt5-sip5), where sip5 is added as new package, while sip stays at version 4, and calibre5 builds successfully.

cc @ento

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytest-xdist: 2.5.0 -> 3.1.0
Date: Sun, 25 Dec 2022 00:29:16 +0000
Message-ID: <200586.c1364601050@nixpkgs.nixlore.dev>
In-Reply-To: <200586@nixpkgs.nixlore.dev>
References: <200586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200586#issuecomment-1364601050
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're basically removing forked from all check phases. Not sure which package will need `pytest-forked` readded.

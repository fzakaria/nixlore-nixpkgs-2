From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-testmon: skip broken tests
Date: Mon, 16 Nov 2020 10:03:39 +0000
Message-ID: <103786.r531173609@nixpkgs.nixlore.dev>
In-Reply-To: <103786@nixpkgs.nixlore.dev>
References: <103786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103786#pullrequestreview-531173609
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@raboof Chose reverting to 1.0.2 which passes its own tests. Doesn't look like any new functionality was added in 1.0.3 and tests are failing in that version.

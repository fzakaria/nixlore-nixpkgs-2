From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplotlib-sixel: add imagemagick runtime dependency
Date: Sun, 02 Jul 2023 00:56:14 +0000
Message-ID: <240733.r1509400939@nixpkgs.nixlore.dev>
In-Reply-To: <240733@nixpkgs.nixlore.dev>
References: <240733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240733#pullrequestreview-1509400939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

can we rather patch https://github.com/jonathf/matplotlib-sixel/blob/master/sixel/sixel.py#L26C17-L26C24 ?

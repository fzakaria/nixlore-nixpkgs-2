From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-datadir: 1.4.1 -> 1.5.0
Date: Tue, 24 Oct 2023 16:16:51 +0000
Message-ID: <259234.c1777579380@nixpkgs.nixlore.dev>
In-Reply-To: <259234@nixpkgs.nixlore.dev>
References: <259234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259234#issuecomment-1777579380
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proper changelog URL: https://github.com/gabrielcnr/pytest-datadir/blob/v1.5.0/CHANGELOG.rst.

Please add it to the commit message, and a changelog URL pattern to `meta.changelog`.

Note that `python3Packages` won't get built by ofBorg. Please use the current python version, e.g. `python311Packages` instead.

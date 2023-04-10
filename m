From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.owslib: disable two failing tests on darwin
Date: Mon, 10 Apr 2023 18:16:02 +0000
Message-ID: <225580.c1502141521@nixpkgs.nixlore.dev>
In-Reply-To: <225580@nixpkgs.nixlore.dev>
References: <225580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225580#issuecomment-1502141521
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3.pkgs.owslib
@ofborg build python311.pkgs.owslib

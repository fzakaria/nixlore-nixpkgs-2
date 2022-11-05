From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.aiolifx-themes: init at v0.2.0
Date: Sat, 05 Nov 2022 12:14:21 +0000
Message-ID: <199687.c1304534969@nixpkgs.nixlore.dev>
In-Reply-To: <199687@nixpkgs.nixlore.dev>
References: <199687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199687#issuecomment-1304534969
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit obnoxious that this package depends on `typer[all]` considering it imports literally none of it.

From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: Alleviate race in scripted test
Date: Wed, 25 Nov 2020 19:55:29 +0000
Message-ID: <104923.c733917950@nixpkgs.nixlore.dev>
In-Reply-To: <104923@nixpkgs.nixlore.dev>
References: <104923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104923#issuecomment-733917950
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, yeah, looks like that's a different flake. Turns out sleeping 10 seconds does not a reliable test make...

From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 14:17:27 +0000
Message-ID: <119319.c818772928@nixpkgs.nixlore.dev>
In-Reply-To: <119319@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#issuecomment-818772928
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stevenroose error build with sandbox true.

How do you do that? I'm trying `nix-build --option build-use-sandbox true . -A peertube --verbose` but that seems to work..

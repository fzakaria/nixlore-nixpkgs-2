From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: 9.3.0 -> 9.4.0
Date: Thu, 02 Feb 2023 01:19:29 +0000
Message-ID: <214060.c1413009806@nixpkgs.nixlore.dev>
In-Reply-To: <214060@nixpkgs.nixlore.dev>
References: <214060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214060#issuecomment-1413009806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on aarch64-darwin due to gfortran, that's not new though.

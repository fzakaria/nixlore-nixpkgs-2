From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03,master] epkowa: driver tarballs hash mismatch
Date: Sat, 25 Jul 2020 19:05:07 +0000
Message-ID: <93812.c663889796@nixpkgs.nixlore.dev>
In-Reply-To: <93812@nixpkgs.nixlore.dev>
References: <93812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93812#issuecomment-663889796
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's a bug in fetchurl that it does not try all the urls until it finds one with matching hash.

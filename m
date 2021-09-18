From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python application spends 5s on importing modules: it doesn't attempt to load pyc files
Date: Sat, 18 Sep 2021 05:30:05 +0000
Message-ID: <132023.c922188322@nixpkgs.nixlore.dev>
In-Reply-To: <132023@nixpkgs.nixlore.dev>
References: <132023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132023#issuecomment-922188322
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/120858 has been merged to master, and I can confirm `numberstation` on my Pinephone is now starting in 4s rather than 7s.

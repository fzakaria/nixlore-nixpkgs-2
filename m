From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 92: luajit-2.0.5: 1 advisory [7.5]
Date: Mon, 31 Aug 2020 14:34:00 +0000
Message-ID: <96828.c683817524@nixpkgs.nixlore.dev>
In-Reply-To: <96828@nixpkgs.nixlore.dev>
References: <96828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96828#issuecomment-683817524
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: vulnix didn't report this for `nixos-unstable` because there we use version "2.0.5-2020-08-05" which appears higher than 2.0.5?  (Well, it is higher, but it didn't contain commit for this issue yet.  Same for our 2.1.)

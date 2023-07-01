From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anuko-time-tracker: improve module options
Date: Sat, 01 Jul 2023 17:43:32 +0000
Message-ID: <240954.c1616017144@nixpkgs.nixlore.dev>
In-Reply-To: <240954@nixpkgs.nixlore.dev>
References: <240954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240954#issuecomment-1616017144
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag thanks in advance for your time and effort. Some module options (`virtualHost` -> `hostname`, addition of `nginx` option) have changed. I didn't consider fallbacks / deprecation warnings as I assume this is not necessary when the package / service module is still in unstable and not part of a past stable nixos release, is that correct?

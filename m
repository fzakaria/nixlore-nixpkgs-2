From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Wed, 14 Apr 2021 00:30:00 +0000
Message-ID: <116365.c819136490@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-819136490
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an update to my branch. Documentation-building now fails in `intclToricRing` when building `normaliz_lib.tex`, which uses the `normaliz` binary. So the next step is to package [Normaliz](https://github.com/Normaliz/Normaliz), I think.

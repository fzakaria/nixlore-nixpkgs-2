From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwatch: 0.3.6 -> 0.3.7
Date: Fri, 08 Jul 2022 13:43:02 +0000
Message-ID: <180268.c1179005135@nixpkgs.nixlore.dev>
In-Reply-To: <180268@nixpkgs.nixlore.dev>
References: <180268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180268#issuecomment-1179005135
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch` and `stdenv` are not being used. Remove it.

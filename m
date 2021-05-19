From: "TaiBa131" <TaiBa131@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: 0.0.13 -> 0.0.15
Date: Wed, 19 May 2021 11:26:19 +0000
Message-ID: <123672.c844010485@nixpkgs.nixlore.dev>
In-Reply-To: <123672@nixpkgs.nixlore.dev>
References: <123672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123672#issuecomment-844010485
X-GitHub-Login: TaiBa131
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should solves https://github.com/NixOS/nixpkgs/issues/123665

How did you end up with those SHA256sums though ?
Doing the same thing, I ended up with:
`sha256 = "0ccbn2399jbv9a1vfvvlv0w7g3w5li1kr2w1wng2qrvp4wjpivlf";`
and
`vendorSha256 = "05bhkljg581wpb4spp8bwaw9fmy7k2d8j4h93flca9hlqimz8ks8";`

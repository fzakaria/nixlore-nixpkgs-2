From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mtxclient, nheko fail to build on aarch64-linux
Date: Fri, 20 Jan 2023 12:07:01 +0000
Message-ID: <211758.c1398287493@nixpkgs.nixlore.dev>
In-Reply-To: <211758@nixpkgs.nixlore.dev>
References: <211758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211758#issuecomment-1398287493
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why a standard library [header](https://en.cppreference.com/w/cpp/header/compare) would depend, let alone be missing, on a different architecture.

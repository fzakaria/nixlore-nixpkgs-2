From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: 0.17.0 -> 0.19.1
Date: Wed, 04 Oct 2023 14:00:03 +0000
Message-ID: <258965.c1746939623@nixpkgs.nixlore.dev>
In-Reply-To: <258965@nixpkgs.nixlore.dev>
References: <258965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258965#issuecomment-1746939623
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 258965` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- curlHTTP3
- curlHTTP3.bin
- curlHTTP3.debug
- curlHTTP3.dev
- curlHTTP3.devdoc
- curlHTTP3.man
- ngtcp2
- ngtcp2.dev
- ngtcp2.doc

Tested `./results/curlHTTP3.bin/bin/curl --http3 https://nichi.co`

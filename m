From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Thu, 11 Feb 2021 09:13:20 +0000
Message-ID: <111687.c777299503@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-777299503
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lovely, thanks for following this up with upstream @lechner. I see upstream already has a [patch](https://github.com/wolfSSL/wolfssl/pull/3745) too. I'll need to keep in mind here to use the new ``--enable-reproducible-builds`` flag for a next release, so nixpkgs can get rid of the configure hack.

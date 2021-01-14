From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Thu, 14 Jan 2021 20:30:20 +0000
Message-ID: <109296.c760457909@nixpkgs.nixlore.dev>
In-Reply-To: <109296@nixpkgs.nixlore.dev>
References: <109296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296#issuecomment-760457909
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> line 55:
> 
> ++ lib.optional libgcrypt
> ++ lib.optional libsodium;
> 
> line 64:
> 
> ++ lib.optional "--with-crypto-library=gcrypt"
> ++ lib.optional "--with-crypto-library=sodium";

Not sure what this means :sweat_smile:

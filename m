From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Thu, 10 Feb 2022 07:43:14 +0000
Message-ID: <158245.c1034589479@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1034589479
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: `vicious` has other "runtime" dependencies like `hddtemp` (that I don't use). How to add it as a dependency such that for users don't use it, they can disable it in an overlay without overriding the whole package?

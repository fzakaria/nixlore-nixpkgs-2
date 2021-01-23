From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Sat, 23 Jan 2021 12:39:23 +0000
Message-ID: <110545.c765966249@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-765966249
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 This evaluation failure is caused by the `ldgallery/viewer` package, which I don't know yet how to regenerate properly (see the list above).

@pacien @zowoq Could you help me fixing this package? Or alternatively, tell me how you invoke the generation script?

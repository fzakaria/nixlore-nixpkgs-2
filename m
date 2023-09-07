From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: add soapysdr plugin dependencies
Date: Thu, 07 Sep 2023 05:08:22 +0000
Message-ID: <253708.c1709483149@nixpkgs.nixlore.dev>
In-Reply-To: <253708@nixpkgs.nixlore.dev>
References: <253708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253708#issuecomment-1709483149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, @wirew0rm , it seems that the Darwin build fails with this change, according to ofborg... I also think that on Hydra it doesn't fail, according to this evaluation for instance:

https://hydra.nixos.org/eval/1799088?filter=gnuradio&compare=1799078&full=#tabs-still-succeed

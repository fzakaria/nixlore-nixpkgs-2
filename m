From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: add soapysdr plugin dependencies
Date: Wed, 13 Sep 2023 19:34:06 +0000
Message-ID: <253708.c1718205631@nixpkgs.nixlore.dev>
In-Reply-To: <253708@nixpkgs.nixlore.dev>
References: <253708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253708#issuecomment-1718205631
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as the problem was already fixed in #253847.

On my desktop computer it also starts without needing to add the core blocks to gnuradio's `GRC_BLOCKS_PATH` so that seems to have been a problem of my local environment.

Thanks @doronbehar & @jiegec for the reviews and inputs!

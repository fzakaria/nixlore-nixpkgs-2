From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/klipper: don't install klipper-genconf
Date: Tue, 22 Aug 2023 09:56:04 +0000
Message-ID: <250685.c1687866175@nixpkgs.nixlore.dev>
In-Reply-To: <250685@nixpkgs.nixlore.dev>
References: <250685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250685#issuecomment-1687866175
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this problem is solved a lot simpler — from what I am seeing, avr-gcc is not required for menuconfig to work

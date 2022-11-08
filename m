From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: fixing aarch64-darwin build
Date: Tue, 08 Nov 2022 07:48:41 +0000
Message-ID: <200156.c1306767511@nixpkgs.nixlore.dev>
In-Reply-To: <200156@nixpkgs.nixlore.dev>
References: <200156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200156#issuecomment-1306767511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose in the worst case we could split aarch64-darwin away, using the older version with security patch (we patch on 22.05).

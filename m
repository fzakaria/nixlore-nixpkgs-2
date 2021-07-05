From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk.frameworks.CoreSymbolication: expose under SDK 11.0
Date: Mon, 05 Jul 2021 19:39:01 +0000
Message-ID: <129292.c874298151@nixpkgs.nixlore.dev>
In-Reply-To: <129292@nixpkgs.nixlore.dev>
References: <129292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129292#issuecomment-874298151
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, it isn't the only evaluation issue on 21.05.  I'm not sure if it makes much sense to really try keeping the property unless some check is running somewhere &ndash; at least in the tarball job; hopefully OfBorg as well in future.

From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] kicad: 7.0.2 -> 7.0.6
Date: Wed, 09 Aug 2023 21:00:04 +0000
Message-ID: <247816.c1672142161@nixpkgs.nixlore.dev>
In-Reply-To: <247816@nixpkgs.nixlore.dev>
References: <247816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247816#issuecomment-1672142161
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like that reused the lines (with old whitespace) as the commits didn't change
you can do `update.sh clean stable` to redo the stable part from scratch

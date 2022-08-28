From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] allow fetchpatch everywhere, without restrictions
Date: Sun, 28 Aug 2022 11:10:06 +0000
Message-ID: <188587.c1229434368@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587#issuecomment-1229434368
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see; there's no way to use `builtin:fetchurl` as part of an FOD unless it is the entire FOD.

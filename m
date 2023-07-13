From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Thu, 13 Jul 2023 10:17:55 +0000
Message-ID: <242970.c1633965195@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1633965195
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about adding versioned top-level attributes like we have `firefox-esr*`?  Otherwise it's e.g. cumbersome to use a wrapped non-default version.

Though they can probably be useful only for several weeks, as the overlap in upstream support isn't that long.

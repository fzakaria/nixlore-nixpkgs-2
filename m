From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmime3: 3.2.7 -> 3.2.11
Date: Mon, 02 May 2022 08:19:02 +0000
Message-ID: <171203.c1114609222@nixpkgs.nixlore.dev>
In-Reply-To: <171203@nixpkgs.nixlore.dev>
References: <171203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171203#issuecomment-1114609222
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I looked at this is that the package started to fail its check phase on aarch64-darwin consistently.  Unfortunately, in the past few days the aarch64-darwin OfBorg won't really work :-/  Still, other platforms build, so I don't expect regression either way.

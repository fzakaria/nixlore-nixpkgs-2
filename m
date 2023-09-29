From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Fri, 29 Sep 2023 19:33:00 +0000
Message-ID: <257535.c1741388878@nixpkgs.nixlore.dev>
In-Reply-To: <257535@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#issuecomment-1741388878
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc I would like to get this merged as-is as any downstream consumer can start building things on the top of that.

Once we understand more how we want to drive this, we can incrementally improve the new APIs.

I also want to discuss the new APIs with @nikstur and @ElvishJerricco.

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: fix build
Date: Tue, 14 Feb 2023 21:36:33 +0000
Message-ID: <216344.c1430409772@nixpkgs.nixlore.dev>
In-Reply-To: <216344@nixpkgs.nixlore.dev>
References: <216344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216344#issuecomment-1430409772
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand — if nothing gets installed anyway, what does this additional patch get us that backporting [my upstream fix](https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/commit/7cd28955a076f08b6b9fa999429a2a506e314af0) and setting `-Dexamples=false` doesn't?

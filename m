From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: 4.0.4 -> 4.1.1
Date: Tue, 15 Feb 2022 07:34:37 +0000
Message-ID: <160107.c1039946196@nixpkgs.nixlore.dev>
In-Reply-To: <160107@nixpkgs.nixlore.dev>
References: <160107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160107#issuecomment-1039946196
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this fixes the PyQt5.sip error. Thanks @doronbehar!

Is there anything from https://github.com/NixOS/nixpkgs/pull/120322 that should be cherry-picked into here?

I can't really see the diff there, due to all the reformats…

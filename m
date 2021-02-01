From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Mon, 01 Feb 2021 14:13:38 +0000
Message-ID: <109013.c770886999@nixpkgs.nixlore.dev>
In-Reply-To: <109013@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#issuecomment-770886999
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the Makefile doesn't support cross compiling flags. I just removed related codes to simplify.

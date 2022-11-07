From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Mon, 07 Nov 2022 12:12:56 +0000
Message-ID: <198470.c1305518700@nixpkgs.nixlore.dev>
In-Reply-To: <198470@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#issuecomment-1305518700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 5 cents: As long as OpenSSL 1.1 is still supported (until 2023/09) we could go back for 22.11 and wait for this mess to resolve itself in that time and ideally not make this a hassle for anyone.

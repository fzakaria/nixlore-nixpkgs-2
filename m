From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.28.0 -> 3.2.1
Date: Sat, 03 Dec 2022 14:39:08 +0000
Message-ID: <187948.c1336173094@nixpkgs.nixlore.dev>
In-Reply-To: <187948@nixpkgs.nixlore.dev>
References: <187948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187948#issuecomment-1336173094
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the security label, because the vulnerabilities have been fixed with 2.28.1.

@felixsinger Can you take care of splitting this up into `mbedtls_2` and `mbedtls_3`?

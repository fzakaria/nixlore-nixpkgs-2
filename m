From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: add glibc debug symbols to debug dirs
Date: Thu, 22 Dec 2022 16:37:10 +0000
Message-ID: <171856.c1363071511@nixpkgs.nixlore.dev>
In-Reply-To: <171856@nixpkgs.nixlore.dev>
References: <171856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171856#issuecomment-1363071511
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's not evaled properly because `debug` do not seem to exist.

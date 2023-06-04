From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add optional support for XOAUTH2 authentication method
Date: Sun, 04 Jun 2023 13:06:16 +0000
Message-ID: <235148.c1575563346@nixpkgs.nixlore.dev>
In-Reply-To: <235148@nixpkgs.nixlore.dev>
References: <235148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235148#issuecomment-1575563346
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm currently traveling without a computer. I guess that xoauth2 authentication gets higher priority than other methods. You might be able to disable it by AuthMechs in mbsync config.

I use xoauth2 with https://github.com/harishkrupo/oauth2ms, which gets the authentication token. I'll write more after getting to a computer.

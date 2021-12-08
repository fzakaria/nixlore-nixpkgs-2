From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package docker-compose not working anymore under Linux
Date: Wed, 08 Dec 2021 18:19:25 +0000
Message-ID: <147450.c989058856@nixpkgs.nixlore.dev>
In-Reply-To: <147450@nixpkgs.nixlore.dev>
References: <147450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147450#issuecomment-989058856
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, very weird. I can confirm that the same `Docker` version in macOS has the `compose` (management) command, so it probably is a problem with the package in Arch Linux as well.

Besides that, shouldn't be an issue with the `docker-compose` NixOS package as well? — at least when installed in Linux (besides NixOS),

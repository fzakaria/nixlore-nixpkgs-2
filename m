From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtsvg fails to build on x86_64-darwin [21.11]
Date: Wed, 05 Jan 2022 00:12:07 +0000
Message-ID: <152902.c1005269326@nixpkgs.nixlore.dev>
In-Reply-To: <152902@nixpkgs.nixlore.dev>
References: <152902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152902#issuecomment-1005269326
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What version of macOS is everyone testing on? hydra uses a very old one, which has a different mechanism for dyld caching.

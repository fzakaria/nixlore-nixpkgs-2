From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: 0.0.10 -> 0.0.11
Date: Wed, 06 Dec 2023 08:57:55 +0000
Message-ID: <259867.c1842458556@nixpkgs.nixlore.dev>
In-Reply-To: <259867@nixpkgs.nixlore.dev>
References: <259867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259867#issuecomment-1842458556
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually had a similar bug on x86-64 until I rebased with master, so I'm a bit unsure where this comes from. 

As an alternative we could use the platform meta tags?

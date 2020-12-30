From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Wed, 30 Dec 2020 04:23:29 +0000
Message-ID: <107784.c752322726@nixpkgs.nixlore.dev>
In-Reply-To: <107784@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#issuecomment-752322726
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I prefer style that put `do` and `then` on their own line as [The Single UNIX Specification](https://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html#tag_18_09_04), many others seem to prefer hanging delimiters:

- https://google.github.io/styleguide/shellguide.html
- https://linuxcommand.org/lc3_adv_standards.php
- https://developer.apple.com/library/archive/documentation/OpenSource/Conceptual/ShellScripting/FlowControl,Expansion,andParsing/FlowControl,Expansion,andParsing.html

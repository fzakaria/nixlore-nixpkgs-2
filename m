From: "kindsun" <kindsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL stopped working in Firefox
Date: Sun, 17 Dec 2023 16:48:42 +0000
Message-ID: <216493.c1859221601@nixpkgs.nixlore.dev>
In-Reply-To: <216493@nixpkgs.nixlore.dev>
References: <216493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216493#issuecomment-1859221601
X-GitHub-Login: kindsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See [#272269 (comment)](https://github.com/NixOS/nixpkgs/issues/272269#issuecomment-1841048492) if you are not on NixOS.

This ended up being the solution for me. Specifically using NixGL as mentioned a little further down in [this comment](https://github.com/NixOS/nixpkgs/issues/272269#issuecomment-1842725794). What I ended up with isn't quite as seamless or repeatable as I'd like, but the other issue seems more focused around this.

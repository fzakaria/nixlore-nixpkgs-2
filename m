From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build asciidoctor because nokogiri misses libxml2
Date: Thu, 04 Nov 2021 08:08:11 +0000
Message-ID: <144493.c960535449@nixpkgs.nixlore.dev>
In-Reply-To: <144493@nixpkgs.nixlore.dev>
References: <144493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144493#issuecomment-960535449
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while!
https://github.com/NixOS/nixpkgs/pull/144582
You guys are welcome to test (just in case I missed something).
(since this breaks asciidoctor, it breaks ripgrep and then a bunch of things.)

From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable HTTP 3 protocol by default
Date: Wed, 29 Jun 2022 17:23:06 +0000
Message-ID: <179579.c1170265212@nixpkgs.nixlore.dev>
In-Reply-To: <179579@nixpkgs.nixlore.dev>
References: <179579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179579#issuecomment-1170265212
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am uncertain whether this is a good idea, quoting from https://curl.se/docs/http3.html:

> HTTP/3 and QUIC support in curl is considered EXPERIMENTAL until further notice. It needs to be enabled at build-time.

> Further development and tweaking of the HTTP/3 support in curl will happen in the master branch using pull-requests, just like ordinary changes.

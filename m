From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.6.5 bootstrap binary installation segfault on musl
Date: Fri, 02 Jul 2021 22:52:59 +0000
Message-ID: <118731.c873292141@nixpkgs.nixlore.dev>
In-Reply-To: <118731@nixpkgs.nixlore.dev>
References: <118731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-873292141
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now bisecting the commits between musl 1.2.1 and 1.2.2, so that we can ask a more informed question upstream.

From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttf-twemoji: init at 14.0.2
Date: Thu, 30 Mar 2023 01:54:01 +0000
Message-ID: <211477.c1489572150@nixpkgs.nixlore.dev>
In-Reply-To: <211477@nixpkgs.nixlore.dev>
References: <211477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211477#issuecomment-1489572150
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason I originally started trying to package ttf-twemoji was because twemoji-color-font has some compatibility issues ...

Yeah, I've never really understood why the SVGinOT project exists, when it seems like the TTF-utilizing version seems to work fine *everywhere*, in comparison. 

> I really wish package search would have come up with twitter-color-emoji, because that would have saved me many hours trying to figure out Fedora's packaging. I'll open a PR adding Twemoji to the description to help with package search.

Good call.

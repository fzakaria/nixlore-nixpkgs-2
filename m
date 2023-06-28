From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo-lang: init at 2.0.0
Date: Wed, 28 Jun 2023 20:53:51 +0000
Message-ID: <240400.c1612091390@nixpkgs.nixlore.dev>
In-Reply-To: <240400@nixpkgs.nixlore.dev>
References: <240400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240400#issuecomment-1612091390
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so sure about including RC compilers without any good reason.
1.1.0 is a released version of the compiler and I confirmed I can compile actual Cairo programs with it, you will have to provide more information.

The packaging of this software is not on par with the rest of Rust programs, please take a look to other Rust programs or how I did the packaging, you have to follow the packaging style in nixpkgs.

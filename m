From: "mehmooda" <mehmooda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: fix cross-compilation
Date: Thu, 02 Jun 2022 23:57:54 +0000
Message-ID: <175996.c1145455058@nixpkgs.nixlore.dev>
In-Reply-To: <175996@nixpkgs.nixlore.dev>
References: <175996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175996#issuecomment-1145455058
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a pending patch already which might fix this. Also makes it ready for mingwW64 in the future.

https://github.com/mehmooda/nixpkgs/commit/611b7e3e9255be07e9cb420617eee43ae87c1bbc#diff-45918b8b6963af0b994edf0adc60abbf9a964e2bbb6b33033c21d4949b66055a

Feel free to take it / clean it up if you want.

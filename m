From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.MojoliciousPluginAssetPack: init at 2.08
Date: Mon, 06 Jul 2020 13:55:09 +0000
Message-ID: <90600.c654254088@nixpkgs.nixlore.dev>
In-Reply-To: <90600@nixpkgs.nixlore.dev>
References: <90600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90600#issuecomment-654254088
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped the `CSS::Sass` dependency as `ExtUtils::CppGuess`  fails to build on darwin.

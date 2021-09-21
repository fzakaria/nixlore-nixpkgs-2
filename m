From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Tue, 21 Sep 2021 06:22:43 +0000
Message-ID: <137066.c923676876@nixpkgs.nixlore.dev>
In-Reply-To: <137066@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#issuecomment-923676876
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is in line with the 4G llvm-aarch64 build we had? I hope that the ghcjs-in-ghc will be smaller, as it will eventually drop some packages from the rather large dependency closure of ghcjs.

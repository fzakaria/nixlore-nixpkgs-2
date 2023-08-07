From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: install with bundle binaries
Date: Mon, 07 Aug 2023 08:52:24 +0000
Message-ID: <247542.c1667460899@nixpkgs.nixlore.dev>
In-Reply-To: <247542@nixpkgs.nixlore.dev>
References: <247542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247542#issuecomment-1667460899
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the best practice to install this directory?

Maybe install `./build/jextract/bin/java` to `$out/libexec/jexract/java`

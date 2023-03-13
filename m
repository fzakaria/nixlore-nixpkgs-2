From: "thlr1" <thlr1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 13 Mar 2023 08:31:10 +0000
Message-ID: <218575.c1465709517@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1465709517
X-GitHub-Login: thlr1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seemed fast for a complete build, are you sure you are not retrieving a cached build?
Using another version is not an option. The project I worked with there was on erlang 24.1.7. Did you try my `shell.nix`?

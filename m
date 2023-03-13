From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 13 Mar 2023 10:01:35 +0000
Message-ID: <218575.c1465839344@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1465839344
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs only promise that the `erlangR24` works if used as is. Here you inject your own version so all bets are off

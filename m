From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 13 Mar 2023 08:28:18 +0000
Message-ID: <218575.c1465706004@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1465706004
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A erlangR25
/nix/store/1nlng2am24va2m3giwwldqipq107pgvh-erlang-25.3
```

erlang 25 works as well, i suggest  you try latest master, or commit that I've used

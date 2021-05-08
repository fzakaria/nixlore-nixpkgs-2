From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to use cargo-binutils ?
Date: Sat, 08 May 2021 09:50:57 +0000
Message-ID: <122166.c835254658@nixpkgs.nixlore.dev>
In-Reply-To: <122166@nixpkgs.nixlore.dev>
References: <122166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122166#issuecomment-835254658
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, are some additional information
```
❯ which rust-size
/nix/store/afaj4d2pmg0hskhv6kgy28lnygfgr5sq-cargo-binutils-0.3.3/bin/rust-size
```

but
```
❯ rust-size --help
Failed to execute tool: size
No such file or directory (os error 2)
```

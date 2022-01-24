From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin_hash: init at 1.0.1
Date: Mon, 24 Jan 2022 15:43:18 +0000
Message-ID: <156497.c1020236537@nixpkgs.nixlore.dev>
In-Reply-To: <156497@nixpkgs.nixlore.dev>
References: <156497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156497#issuecomment-1020236537
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nixpkgs-review pr 156497`:
```
error: hash mismatch in fixed-output derivation '/nix/store/xspchm5hfm592nvrlv7hlyjz61xi525a-groestlcoin_hash-1.0.1.tar.gz.drv':
         specified: sha256-qVkjviwsKaDMBrf9VwwCzzz1/xPcUdpYd0eAeckiAqY=
            got:    sha256-Nkco8ZA0rJaT9Mx4NIcptMvzd4h0BsRn2+gomdesirg=
```

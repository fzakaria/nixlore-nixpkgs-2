From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix isabelle on darwin
Date: Thu, 23 Jun 2022 23:13:40 +0000
Message-ID: <178731.c1165000202@nixpkgs.nixlore.dev>
In-Reply-To: <178731@nixpkgs.nixlore.dev>
References: <178731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178731#issuecomment-1165000202
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store -r /nix/store/dnlpjry9kag02ypb4pbp05r3xdqh4ar5-gcc-4.9.4.drv
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/cfylkxnli0dk84kpndgxf40vqc8ya12a-gcc-4.9.4-info
/nix/store/m2vi2zbn4n4asy1xj2g1x9r1r0h05ayg-gcc-4.9.4-man
/nix/store/rrbknqy201sja4llh2h96bx0k2ym1fc5-gcc-4.9.4
```

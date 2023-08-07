From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.18.0 -> 0.18.1
Date: Mon, 07 Aug 2023 03:40:49 +0000
Message-ID: <242232.c1667138201@nixpkgs.nixlore.dev>
In-Reply-To: <242232@nixpkgs.nixlore.dev>
References: <242232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242232#issuecomment-1667138201
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada 

on latest staging thrift builds for me, 

```
git show
commit 6311c0f6efb1432a5f13df83a89b38106a0401ee (HEAD -> staging, origin/staging)
```

```
nix-build -A thrift
/nix/store/1xy1j3f1xcjfj9bwj525fk71sih311ky-thrift-0.18.1
```

I even tried https://github.com/NixOS/nixpkgs/pull/241558/commits/90500b167084b87a385c68f29de128418bc2da35

and it still builds

:shrug:

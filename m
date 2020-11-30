From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sile:_0.10.12_=E2=86=92_0.10.13?=
Date: Mon, 30 Nov 2020 17:15:00 +0000
Message-ID: <105438.c735921375@nixpkgs.nixlore.dev>
In-Reply-To: <105438@nixpkgs.nixlore.dev>
References: <105438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105438#issuecomment-735921375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full log https://termbin.com/w11x

I found something interesting. 

```
./libtool: line 8118: func_munge_path_list: command not found
```

If this does not help just mark it broken on darwin. I have no idea right now either.

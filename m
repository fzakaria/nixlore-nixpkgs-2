From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: add pkg to the lexical scope of opengl.extraPackages
Date: Wed, 02 Sep 2020 16:05:28 +0000
Message-ID: <96960.c685836132@nixpkgs.nixlore.dev>
In-Reply-To: <96960@nixpkgs.nixlore.dev>
References: <96960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96960#issuecomment-685836132
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk added this snippet recently, (merged by @mweinelt) #95086

Thanks :+1: . Good catch! Could you also update the other examples using `extraPackages` in the same chapter? Could you also change the commit message to something like:

```
nixos/manual: add pkg to the lexical scope of opengl.extraPackages
```

? Makes it easier to change changes to the manual specifically :).

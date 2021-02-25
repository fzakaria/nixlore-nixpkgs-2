From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_julia-mono:_0.022_=E2=86=92_0.027?=
Date: Thu, 25 Feb 2021 01:05:50 +0000
Message-ID: <104477.c785500071@nixpkgs.nixlore.dev>
In-Reply-To: <104477@nixpkgs.nixlore.dev>
References: <104477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104477#issuecomment-785500071
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal there are postfetch actions. Also you'd probably need `--unpack`. In this case:
```
sha256-RtB0CRBbV5vn3zOBh4yX2ZU2Y50w6iwQEjLVK3CKYNM=
```
or
```
sha256:1aqkgaml36nfb15y3i29cpvqpidgz80xnibpyz2382y7qsz11wvz
```
would work.

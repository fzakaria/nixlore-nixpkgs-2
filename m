From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 7.36.1 -> 8.0.3
Date: Wed, 03 Mar 2021 06:20:41 +0000
Message-ID: <111382.c789469543@nixpkgs.nixlore.dev>
In-Reply-To: <111382@nixpkgs.nixlore.dev>
References: <111382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111382#issuecomment-789469543
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this has additional libraries not yet included in the derivation.
```
       libdrm.so.2 => not found
        libgbm.so.1 => not found
```

From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-18_x: fix cross compilation to aarch64-linux
Date: Tue, 06 Sep 2022 01:17:59 +0000
Message-ID: <189938.c1237561988@nixpkgs.nixlore.dev>
In-Reply-To: <189938@nixpkgs.nixlore.dev>
References: <189938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189938#issuecomment-1237561988
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be better to `fetchpatch` [nodejs/node#43200](https://github.com/nodejs/node/pull/43200) and `revert = true`.

Done :+1:

From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sat, 13 Nov 2021 21:48:43 +0000
Message-ID: <145795.c968145099@nixpkgs.nixlore.dev>
In-Reply-To: <145795@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#issuecomment-968145099
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, I am not sure how to run NixOS tests.
> 
> https://nixos.org/manual/nixos/unstable/index.html#sec-running-nixos-tests

Thanks! Both tests is ok.

But I think we need to modify the current module to use a different version that default (v3.3).

EDIT: Done.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] py-slvs: Init at 1.0.1
Date: Thu, 23 Sep 2021 06:36:44 +0000
Message-ID: <138630.c925540876@nixpkgs.nixlore.dev>
In-Reply-To: <138630@nixpkgs.nixlore.dev>
References: <138630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138630#issuecomment-925540876
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not building from source, because I have no idea how to build the native component sweat_smile

you will mostly like need to expose these dependencies https://github.com/realthunder/slvs_py/blob/master/pyobject.toml, and pull from source

From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3.withProvers: add dontUnpack
Date: Fri, 10 Dec 2021 08:41:22 +0000
Message-ID: <149459.c990739473@nixpkgs.nixlore.dev>
In-Reply-To: <149459@nixpkgs.nixlore.dev>
References: <149459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149459#issuecomment-990739473
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. But this is not enough. Build still fails with:
~~~
why3 config: unrecognized option '--detect-provers'
~~~

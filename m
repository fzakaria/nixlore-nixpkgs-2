From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: upgrade faust from qt4 to qt5
Date: Wed, 06 Jul 2022 22:57:26 +0000
Message-ID: <180387.c1176836200@nixpkgs.nixlore.dev>
In-Reply-To: <180387@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387#issuecomment-1176836200
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe you can somehow incorporate `makeBinaryWrapper` or `makeWrapper` into this, instead of rolling your own? not sure if there's a good way to do that :thinking:

That is what I tried first, but I have not found a way to call these at runtime.

Do you have any idea how I could get `faust2lv2` working with `qt5`?

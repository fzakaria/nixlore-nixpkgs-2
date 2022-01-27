From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatty: 0.4.0 -> 0.6.0
Date: Thu, 27 Jan 2022 19:45:56 +0000
Message-ID: <156791.c1023579597@nixpkgs.nixlore.dev>
In-Reply-To: <156791@nixpkgs.nixlore.dev>
References: <156791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156791#issuecomment-1023579597
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this version of chatty require that we use mmsd-tng? https://gitlab.com/kop316/mmsd

https://source.puri.sm/Librem5/chatty/-/blob/da26b33a98137e542efd840eadae426b0cdb7b42/debian/control#L42 indicates that the dependency is an optional.

LGTM.

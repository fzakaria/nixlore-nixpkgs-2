From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "hello: 2.10 -> 2.12"
Date: Sun, 06 Feb 2022 07:56:23 +0000
Message-ID: <158328.c1030772034@nixpkgs.nixlore.dev>
In-Reply-To: <158328@nixpkgs.nixlore.dev>
References: <158328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158328#issuecomment-1030772034
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we confirm this is a fix via a build of the job on Darwin, (ie: rule out that it wasn't some other change due to compilers). I don't have an OSX machine handy at the moment.

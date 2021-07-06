From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document arguments for qt mkDerivation hooks
Date: Tue, 06 Jul 2021 14:35:14 +0000
Message-ID: <129437.c874816118@nixpkgs.nixlore.dev>
In-Reply-To: <129437@nixpkgs.nixlore.dev>
References: <129437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129437#issuecomment-874816118
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also not entirely obvious that `qmake` needs to be added as a build input to activate the hook, but it's easy to remember once you realize you forgot to do it.

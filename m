From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add hack to fix cmake canExecute cross-compilation
Date: Wed, 31 Jan 2024 00:38:11 +0000
Message-ID: <251853.c1918154458@nixpkgs.nixlore.dev>
In-Reply-To: <251853@nixpkgs.nixlore.dev>
References: <251853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251853#issuecomment-1918154458
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a [fix](https://github.com/libjpeg-turbo/libjpeg-turbo/commit/b6ee1016abbc55116304ad396cf88aa19391e10a) for libjpeg-turbo accepted upstream, but we'll need to update libjpeg_turbo in Nixpkgs before we can apply it. #285136

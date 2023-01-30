From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: Allow built-in libraries to clash
Date: Mon, 30 Jan 2023 23:00:56 +0000
Message-ID: <213577.c1409488347@nixpkgs.nixlore.dev>
In-Reply-To: <213577@nixpkgs.nixlore.dev>
References: <213577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213577#issuecomment-1409488347
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we split ocaml compiler instead ? so that it has native stdlib when compiling native binary and cross stdlib to compile cross library ?

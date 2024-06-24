From: "jtszalay" <jtszalay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Mon, 24 Jun 2024 13:54:26 +0000
Message-ID: <243432.c2186641393@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-2186641393
X-GitHub-Login: jtszalay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr I started pulling this into my repo but I see the following:

> error: collision between `/nix/store/ds3v28pivv80lvwr4xfa39g9hjrar015-protoc-gen-connect-es-1.4.0/lib/node_modules/null/dist/cjs/src/typescript.js' and `/nix/store/yrh9ikqfchzg00dv8j7i2gxirdvylh6x-protoc-gen-es-1.10.0/lib/node_modules/null/dist/cjs/src/typescript.js'

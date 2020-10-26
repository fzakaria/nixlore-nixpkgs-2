From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] wasmtime: 0.19.0 -> 0.20.0
Date: Mon, 26 Oct 2020 11:48:21 +0000
Message-ID: <101499.c716496482@nixpkgs.nixlore.dev>
In-Reply-To: <101499@nixpkgs.nixlore.dev>
References: <101499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101499#issuecomment-716496482
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 0.20.0 has a stack unwinding bug. Let's be conservative here.

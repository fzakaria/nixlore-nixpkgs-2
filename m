From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: use hydraPlatforms instead of doCheck
Date: Wed, 03 May 2023 07:28:02 +0000
Message-ID: <229552.c1532571373@nixpkgs.nixlore.dev>
In-Reply-To: <229552@nixpkgs.nixlore.dev>
References: <229552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229552#issuecomment-1532571373
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this; I want to first check if `doCheck` can be used with stdenv inspecting CPU features, and use that instead.

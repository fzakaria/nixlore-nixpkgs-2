From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper buildInputs to nativeBuildInputs, makeWrapper: use proper shell when cross-compiling
Date: Sun, 07 Feb 2021 09:29:54 +0000
Message-ID: <112276.c774642044@nixpkgs.nixlore.dev>
In-Reply-To: <112276@nixpkgs.nixlore.dev>
References: <112276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112276#issuecomment-774642044
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though I notice potentially many other incorrect placements of dependencies in `buildInputs`, I will restrict myself to moving `makeWrapper` only.

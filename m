From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: cross: updateAutotoolsGnuConfigScriptsHook unconditionally
Date: Wed, 16 Aug 2023 14:02:16 +0000
Message-ID: <249071.c1680677725@nixpkgs.nixlore.dev>
In-Reply-To: <249071@nixpkgs.nixlore.dev>
References: <249071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249071#issuecomment-1680677725
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/3b8e3c1f3de24472dd6dbd1fcdb3912a067bd70c#diff-bf918d7f48f6a34a4a1acb33373dee717cff2c3f5503a7ca41d90e5f289faf1eR615 doesn't that line make it part of the final stdenv / used by anything which is built with that stdenv?

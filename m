From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Sun, 10 Jan 2021 21:23:28 +0000
Message-ID: <108938.c757546304@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-757546304
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta = with stdenv.lib;` trewide rewrite in https://github.com/NixOS/nixpkgs/pull/108978

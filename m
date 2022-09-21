From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: Add auto-updater script
Date: Wed, 21 Sep 2022 16:28:47 +0000
Message-ID: <192265.c1253946797@nixpkgs.nixlore.dev>
In-Reply-To: <192265@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265#issuecomment-1253946797
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is part of the coreutils package. Or you can just do it in `jq` with https://stedolan.github.io/jq/manual/#Array/StringSlice:.[10:15]

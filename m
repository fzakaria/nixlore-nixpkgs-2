From: "cherusk" <cherusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos manual: missing warning about firmware
Date: Mon, 05 Dec 2022 20:57:19 +0000
Message-ID: <163586.c1338150938@nixpkgs.nixlore.dev>
In-Reply-To: <163586@nixpkgs.nixlore.dev>
References: <163586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163586#issuecomment-1338150938
X-GitHub-Login: cherusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had similar issue during upgrade from 22.05 -> 22.11, resolved by adding the flag @bgohla provided.

My init-system is systemd though.

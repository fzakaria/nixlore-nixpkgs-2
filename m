From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneDNN: 2.0 -> 2.1
Date: Mon, 22 Feb 2021 07:53:53 +0000
Message-ID: <113488.c783169269@nixpkgs.nixlore.dev>
In-Reply-To: <113488@nixpkgs.nixlore.dev>
References: <113488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113488#issuecomment-783169269
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Testing another alpha feature:
> 
> oneDNN: Ask if ouput path lib (46.2M) could be split with outputs = [ ... "lib" ];

Not sure I follow, this derivation already uses split outputs.

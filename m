From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender 3.4.1 -> 3.5.1
Date: Wed, 03 May 2023 20:25:40 +0000
Message-ID: <229570.r1411749110@nixpkgs.nixlore.dev>
In-Reply-To: <229570@nixpkgs.nixlore.dev>
References: <229570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229570#pullrequestreview-1411749110
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux:

- Builds
- Starts
- Basic UI functionality
- Render in Eevee + Cycles of default scene
- Build is reproducible (`nix build --rebuild --keep-failed` is ok)

Reviewed-by: amarshall <amarshall@users.noreply.github.com>

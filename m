From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove wrapper scripts from musl causing a glibc dependency
Date: Wed, 16 Dec 2020 17:18:53 +0000
Message-ID: <106940.c746667374@nixpkgs.nixlore.dev>
In-Reply-To: <106940@nixpkgs.nixlore.dev>
References: <106940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106940#issuecomment-746667374
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think -dev shouldn't depend on bash and glibc by default, but I agree with comments that removing the scripts isn't the right path. Closing

From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Fri, 11 Jun 2021 02:02:00 +0000
Message-ID: <126557.c859206187@nixpkgs.nixlore.dev>
In-Reply-To: <126557@nixpkgs.nixlore.dev>
References: <126557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126557#issuecomment-859206187
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to diffoscope, there are no changes to the output (modulo self-references) so this should be a safe rebuild.

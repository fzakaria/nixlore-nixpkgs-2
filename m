From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso does not install on osX
Date: Fri, 15 Oct 2021 01:03:40 +0000
Message-ID: <141638.c943878522@nixpkgs.nixlore.dev>
In-Reply-To: <141638@nixpkgs.nixlore.dev>
References: <141638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141638#issuecomment-943878522
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot install libraries (https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F), they need to be added to the package definition.

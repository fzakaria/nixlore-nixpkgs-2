From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glab: install shell completions
Date: Tue, 12 Apr 2022 12:27:34 +0000
Message-ID: <168166.c1096661341@nixpkgs.nixlore.dev>
In-Reply-To: <168166@nixpkgs.nixlore.dev>
References: <168166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168166#issuecomment-1096661341
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is however an older PR (#166580) that takes into account cross-compilation, but does not use `installShellFiles`. I think it would be nice to have a PR which does both.

From: "keith" <keith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: do not install distributed zsh completion
Date: Wed, 16 Dec 2020 00:18:07 +0000
Message-ID: <98010.c745665894@nixpkgs.nixlore.dev>
In-Reply-To: <98010@nixpkgs.nixlore.dev>
References: <98010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98010#issuecomment-745665894
X-GitHub-Login: keith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking for a recommendation here from someone who prefers the completion that ships with Git. I converted to nix from homebrew on macOS and at least 1 place where the git completion is superior is with custom `git-foo` binaries elsewhere in your $PATH. The git completion handles these but the default zsh completion doesn't.

How are situations like this normally handled? Would supporting both cases (but the current value as the default) be a proper path forward?

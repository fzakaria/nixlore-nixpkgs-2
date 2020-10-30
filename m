From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Fri, 30 Oct 2020 22:21:08 +0000
Message-ID: <101139.c719825698@nixpkgs.nixlore.dev>
In-Reply-To: <101139@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#issuecomment-719825698
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this [breaks](https://github.com/NixOS/nixpkgs/pull/102191) `lib.commitIdFromGitRepo`.

From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit pygrep hooks fail: Error while finding module specification for 'pre_commit.languages.pygrep'
Date: Tue, 14 Nov 2023 18:04:30 +0000
Message-ID: <173707.c1810845486@nixpkgs.nixlore.dev>
In-Reply-To: <173707@nixpkgs.nixlore.dev>
References: <173707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173707#issuecomment-1810845486
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential fix which doesn't require changing the python provided in the nix shell: https://github.com/NixOS/nixpkgs/pull/267499

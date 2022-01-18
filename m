From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipenv: add completion
Date: Tue, 18 Jan 2022 15:18:41 +0000
Message-ID: <155216.c1015514985@nixpkgs.nixlore.dev>
In-Reply-To: <155216@nixpkgs.nixlore.dev>
References: <155216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155216#issuecomment-1015514985
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use [`installShellCompletion`](https://nixos.org/manual/nixpkgs/stable/#installshellfiles) instead of doing it manually

Thanks for the review :) I made a change for pipenv to use `installShellCompletion`

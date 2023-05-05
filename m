From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Fri, 05 May 2023 18:54:05 +0000
Message-ID: <230030.c1536647106@nixpkgs.nixlore.dev>
In-Reply-To: <230030@nixpkgs.nixlore.dev>
References: <230030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230030#issuecomment-1536647106
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is preventing `nixos-rebuild switch` from succeeding if the user requests the `vscode-extensions.ms-python.python` package.

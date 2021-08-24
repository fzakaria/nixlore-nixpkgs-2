From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boto is broken when used by google-compute-engine nixpkg derivation
Date: Tue, 24 Aug 2021 08:19:32 +0000
Message-ID: <135023.c904427884@nixpkgs.nixlore.dev>
In-Reply-To: <135023@nixpkgs.nixlore.dev>
References: <135023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135023#issuecomment-904427884
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a PR to fix it by specifying a different Python version: https://github.com/NixOS/nixpkgs/pull/135505

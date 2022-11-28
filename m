From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Mon, 28 Nov 2022 17:10:09 +0000
Message-ID: <199851.c1329451156@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1329451156
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Over the last few weeks I have added some considerable features:

- tests
- more packages
- overridePackage support
- More documentation, including a demo of flake support

I have also created a script for updating sources ("https://github.com/hraban/nix-update-sources"). It's only a POC, but it demonstrates that this is possible. It also dogfoods the project.

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Fri, 05 May 2023 10:31:21 +0000
Message-ID: <230030.c1536055173@nixpkgs.nixlore.dev>
In-Reply-To: <230030@nixpkgs.nixlore.dev>
References: <230030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230030#issuecomment-1536055173
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so interestingly 

`nix build github:NixOS/nixpkgs/2f5f736c2cf82f62752b86b5b16344829051dd7b#python310Packages.debugpy`

builds for me

but master fails ... either its flaky tests or something else happening

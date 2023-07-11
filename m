From: "bigluck" <bigluck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry-core-1.6.1 required by poetry-1.5.1 on x86_64-darwin
Date: Tue, 11 Jul 2023 14:38:00 +0000
Message-ID: <242846.c1630953877@nixpkgs.nixlore.dev>
In-Reply-To: <242846@nixpkgs.nixlore.dev>
References: <242846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242846#issuecomment-1630953877
X-GitHub-Login: bigluck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @duckpuppy , that's strange, I'm new on nix and I thought the version nix were installing was the one I got using `nix-env --query --available poetry` (`poetry-1.5.1`). 
Looking on github the official poetry version is 1.5.1 (https://github.com/python-poetry/poetry) while poetry-core is 1.6.1 (https://github.com/python-poetry/poetry-core)

but it seems that poetry-1.5.1 is failing. If not, can I ask your support to "decode" the logs? :) 

Thanks

From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-cdk: Can not initialize project
Date: Tue, 20 Feb 2024 05:14:26 +0000
Message-ID: <236151.c1953500613@nixpkgs.nixlore.dev>
In-Reply-To: <236151@nixpkgs.nixlore.dev>
References: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151#issuecomment-1953500613
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schlarpc, reset of `devDependencies` seems to happen here: https://github.com/NixOS/nixpkgs/blob/fa15b53dbea5028db38d6e09b4cef6eba42aeebb/pkgs/development/node-packages/node-env.nix#L169.

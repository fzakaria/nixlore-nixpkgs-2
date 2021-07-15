From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add various lsp and formatter packages in Node.js
Date: Thu, 15 Jul 2021 20:50:35 +0000
Message-ID: <129320.c881004398@nixpkgs.nixlore.dev>
In-Reply-To: <129320@nixpkgs.nixlore.dev>
References: <129320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129320#issuecomment-881004398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess I should be running that from the root directory? But I still got the same error. Is `node-env.nix` generated?
> 
> ```
> ~/Desktop/nixpkgs master
> ❯ (cd pkgs/development/node-packages && ./generate.sh)
> error: getting status of '/Users/hugosum/Desktop/nixpkgs/pkgs/development/node-packages/node-env.nix': No such file or directory
> (use '--show-trace' to show detailed location information)
> ```

I think that file is missing but I am not sure why and why it fails.

From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-system-extensions: WIP
Date: Sat, 11 Dec 2021 21:35:26 +0000
Message-ID: <148235.c991790982@nixpkgs.nixlore.dev>
In-Reply-To: <148235@nixpkgs.nixlore.dev>
References: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235#issuecomment-991790982
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I like the idea I'm not sure if we should do this as long as you can easily download extensions from the website / use extensionsFromVscodeMarketplace and declaratively use them. Of course some users don't want to configure everything declaratively but I think this is a drawback you sometimes need to make with nix.

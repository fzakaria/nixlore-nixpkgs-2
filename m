From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: configuration-common.nix add imports at top of file
Date: Fri, 25 Mar 2022 08:54:18 +0000
Message-ID: <165668.c1078794897@nixpkgs.nixlore.dev>
In-Reply-To: <165668@nixpkgs.nixlore.dev>
References: <165668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165668#issuecomment-1078794897
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too bad `with` kills static scope checking, but I don't think we want to repeat everything :shrug:

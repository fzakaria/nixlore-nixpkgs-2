From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: fix nix-env version parsing
Date: Sat, 30 Apr 2022 17:35:51 +0000
Message-ID: <170967.c1114025324@nixpkgs.nixlore.dev>
In-Reply-To: <170967@nixpkgs.nixlore.dev>
References: <170967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170967#issuecomment-1114025324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense if there are multiple packages and ideally it should be part of meta because parsing pname for information is always a bad idea.

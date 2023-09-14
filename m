From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: inadyn
Date: Thu, 14 Sep 2023 23:43:36 +0000
Message-ID: <242330.c1720291203@nixpkgs.nixlore.dev>
In-Reply-To: <242330@nixpkgs.nixlore.dev>
References: <242330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242330#issuecomment-1720291203
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a pretty barebones module for my personal config here https://gitlab.com/lunik1/nix-config/-/blob/master/modules/system/inadyn.nix?ref_type=heads. It runs inadyn in oneshot mode using a timer, and is configured entirely by specufying a `configFile`.

From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add openjdk15
Date: Thu, 03 Dec 2020 19:23:16 +0000
Message-ID: <100403.c738240441@nixpkgs.nixlore.dev>
In-Reply-To: <100403@nixpkgs.nixlore.dev>
References: <100403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100403#issuecomment-738240441
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This way we only have one non-LTS jdk for people to choose from.

If we need to build it to bootstrap openjdk15 anyway, what is the advantage of not exposing it in `all-packages.nix`?

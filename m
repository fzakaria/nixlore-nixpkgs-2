From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Sat, 29 Oct 2022 10:15:58 +0000
Message-ID: <198317.c1295793162@nixpkgs.nixlore.dev>
In-Reply-To: <198317@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#issuecomment-1295793162
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need this? You nix example can be done via include or nix module system itself.

It does seems to me that this is a highly specific use case that makes more sense to be kept in a private config. I may be wrong here though.

From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Fri, 15 Sep 2023 14:30:52 +0000
Message-ID: <253428.c1721378942@nixpkgs.nixlore.dev>
In-Reply-To: <253428@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#issuecomment-1721378942
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated branch:

* rebased onto current `nixos-unstable`
* version numbers in first commit updated to newest `tsm-client` version 8.1.20 (see also https://github.com/NixOS/nixpkgs/pull/255304 ).
* package tests still pass (tested *also* with https://github.com/NixOS/nixpkgs/pull/255304 merged with the pull request at hand, i.e., with `tsm-client` 8.1.20.0).

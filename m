From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix buildMachines eval
Date: Fri, 28 Jan 2022 10:24:44 +0000
Message-ID: <157080.c1024079530@nixpkgs.nixlore.dev>
In-Reply-To: <157080@nixpkgs.nixlore.dev>
References: <157080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157080#issuecomment-1024079530
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And this is why we want static type checks

Sure, but we need tests too, and we can have tests today. The same can't be said about types for Nix.

As a reminder, an earlier project failed and the active project for typing Nix doesn't build on the Nix language.

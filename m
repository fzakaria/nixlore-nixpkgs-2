From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: remove network-setup unit if unused
Date: Thu, 23 Jun 2022 11:42:27 +0000
Message-ID: <176379.c1164305002@nixpkgs.nixlore.dev>
In-Reply-To: <176379@nixpkgs.nixlore.dev>
References: <176379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176379#issuecomment-1164305002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are probably using one of these functions https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces-scripted.nix#L597-L604

Isn'T scripted networking required to use those?

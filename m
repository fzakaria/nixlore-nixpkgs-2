From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zola` fails to build due to a hash mismatch on latest nixpkgs unstable
Date: Sat, 24 Jul 2021 12:51:58 +0000
Message-ID: <131328.c886049421@nixpkgs.nixlore.dev>
In-Reply-To: <131328@nixpkgs.nixlore.dev>
References: <131328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131328#issuecomment-886049421
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your flake points to nixos-unstable, not nixpkgs-unstable.

https://nixpk.gs/pr-tracker.html?pr=130569 the PR with the fix hasn't reached that channel yet

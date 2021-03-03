From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp plugin wavelet-sharpen replaces gimp on upgrade
Date: Wed, 03 Mar 2021 16:40:08 +0000
Message-ID: <114995.c789861075@nixpkgs.nixlore.dev>
In-Reply-To: <114995@nixpkgs.nixlore.dev>
References: <114995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114995#issuecomment-789861075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I can’t wait for `nix-env` to be abandoned.

This is a regression caused by https://github.com/NixOS/nixpkgs/commit/ef5475235ce4f3d1405dca5653cbe3599f0ff637 cc @erictapen

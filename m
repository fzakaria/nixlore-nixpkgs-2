From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: build extraUtils without compiler
Date: Wed, 08 Feb 2023 04:03:37 +0000
Message-ID: <213782.c1421965285@nixpkgs.nixlore.dev>
In-Reply-To: <213782@nixpkgs.nixlore.dev>
References: <213782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213782#issuecomment-1421965285
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke luksroot's YubiKey support: #215243

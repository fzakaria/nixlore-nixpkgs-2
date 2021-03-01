From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crypto++: Fix static build and also do multiple outputs
Date: Mon, 01 Mar 2021 00:34:05 +0000
Message-ID: <110901.c787559913@nixpkgs.nixlore.dev>
In-Reply-To: <110901@nixpkgs.nixlore.dev>
References: <110901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110901#issuecomment-787559913
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `amule`: https://hydra.nixos.org/job/nixpkgs/trunk/amule.aarch64-linux

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-05-25
Date: Wed, 31 May 2023 10:28:20 +0000
Message-ID: <233944.c1569930340@nixpkgs.nixlore.dev>
In-Reply-To: <233944@nixpkgs.nixlore.dev>
References: <233944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233944#issuecomment-1569930340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, a channel-blocking regression got unnoticed until merge:
https://hydra.nixos.org/build/222130292
(currently being bisected; [chat](https://matrix.to/#/#staging:nixos.org))

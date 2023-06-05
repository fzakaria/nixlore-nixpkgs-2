From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libssh2: propagate openssl
Date: Mon, 05 Jun 2023 12:39:23 +0000
Message-ID: <236082.c1576713123@nixpkgs.nixlore.dev>
In-Reply-To: <236082@nixpkgs.nixlore.dev>
References: <236082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236082#issuecomment-1576713123
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example breakage that hasn't been fixed before this PR:
https://hydra.nixos.org/build/222802512/nixlog/3/tail

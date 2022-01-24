From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: fix #153766
Date: Mon, 24 Jan 2022 17:30:56 +0000
Message-ID: <153866.c1020357527@nixpkgs.nixlore.dev>
In-Reply-To: <153866@nixpkgs.nixlore.dev>
References: <153866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153866#issuecomment-1020357527
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get rid of all accesses to environment variables, I already did that in https://github.com/NixOS/nixpkgs/pull/153854/files
And you will also need @tfc s approval as he's the code owner

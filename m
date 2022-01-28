From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Fri, 28 Jan 2022 00:02:10 +0000
Message-ID: <139075.c1023752136@nixpkgs.nixlore.dev>
In-Reply-To: <139075@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#issuecomment-1023752136
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, this broke the evaluation for any/everyone using `nix.buildMachines`

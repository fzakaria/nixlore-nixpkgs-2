From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building nix-du fails with "error: 'requireGcStore' was not declared in this scope"
Date: Sat, 23 Apr 2022 14:32:24 +0000
Message-ID: <169863.c1107512696@nixpkgs.nixlore.dev>
In-Reply-To: <169863@nixpkgs.nixlore.dev>
References: <169863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169863#issuecomment-1107512696
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is due to nix 2.8, see #169952

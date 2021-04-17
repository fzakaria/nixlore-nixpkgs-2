From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: extraConfig goes first
Date: Sat, 17 Apr 2021 11:17:18 +0000
Message-ID: <119353.c821807410@nixpkgs.nixlore.dev>
In-Reply-To: <119353@nixpkgs.nixlore.dev>
References: <119353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119353#issuecomment-821807410
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `type = "lines";` the values will be merged and the current behavior will be preserved.

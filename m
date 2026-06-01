From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers ignore networking.nameservers, even with privateNetwork=true
Date: Mon, 01 Jun 2026 02:03:44 +0000
Message-ID: <162686.c4589016478@nixpkgs.nixlore.dev>
In-Reply-To: <162686@nixpkgs.nixlore.dev>
References: <162686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162686#issuecomment-4589016478
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution is to use
https://github.com/fpletz/nixos-nspawn

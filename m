From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autossh does not work
Date: Tue, 10 Oct 2023 04:16:40 +0000
Message-ID: <260131.c1754325897@nixpkgs.nixlore.dev>
In-Reply-To: <260131@nixpkgs.nixlore.dev>
References: <260131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260131#issuecomment-1754325897
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
It seems that it works if you specify the `-M` option. However, this is still unexpected behavior as the `-M` option is listed as optional in the usage and in the man pages.

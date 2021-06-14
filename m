From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Mon, 14 Jun 2021 06:03:24 +0000
Message-ID: <107938.c860393194@nixpkgs.nixlore.dev>
In-Reply-To: <107938@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#issuecomment-860393194
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No @dotlambda, that's not reasonable - I'm not going to ask upstream to start making environment variables for every CLI option.
We can and should fix it in our NixOS service scripts.

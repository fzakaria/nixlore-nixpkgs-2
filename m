From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 Feature Freeze
Date: Sun, 16 May 2021 11:46:47 +0000
Message-ID: <121972.c841806138@nixpkgs.nixlore.dev>
In-Reply-To: <121972@nixpkgs.nixlore.dev>
References: <121972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121972#issuecomment-841806138
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get https://github.com/NixOS/nixpkgs/pull/121588 before freeze?
It renames `sip` to `sip_4` and `sip_5` to `sip`. `sip_5` never made it into stable, so if we rename it now we can avoid adding an alias.

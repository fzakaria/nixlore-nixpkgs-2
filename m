From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc/fish/nixos-env-preinit.fish` is run after fish-internal `config.fish`, destroying `$fish_function_path`
Date: Sat, 25 Feb 2023 19:21:56 +0000
Message-ID: <218306.c1445186722@nixpkgs.nixlore.dev>
In-Reply-To: <218306@nixpkgs.nixlore.dev>
References: <218306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218306#issuecomment-1445186722
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, please use that as a "workaround" (IMO it's better anyways). I'll see to looking into why/when this regressed. Thank you for the report!

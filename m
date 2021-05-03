From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.nix: Split "less -R" into PAGER and LESS
Date: Mon, 03 May 2021 15:07:14 +0000
Message-ID: <110960.c831321778@nixpkgs.nixlore.dev>
In-Reply-To: <110960@nixpkgs.nixlore.dev>
References: <110960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110960#issuecomment-831321778
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I'm not against this change (although I'll have to override `LESS` after this, since I don't like `-R` as default behaviour). This might be a bug you should file with the author(s) of `nb`, however.

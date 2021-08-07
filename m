From: "nothingmuch" <nothingmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogled-chromium crashes when opening file dialog
Date: Sat, 07 Aug 2021 22:43:55 +0000
Message-ID: <132934.c894714639@nixpkgs.nixlore.dev>
In-Reply-To: <132934@nixpkgs.nixlore.dev>
References: <132934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132934#issuecomment-894714639
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thank you! With 21.11-pre-15262-g112554f3a1e I can no longer reproduce using `nix-shell -I . -p ungoogled-chromium`.

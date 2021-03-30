From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmni{,srv}: init at 2021-03-26
Date: Tue, 30 Mar 2021 18:00:24 +0000
Message-ID: <118056.c810463477@nixpkgs.nixlore.dev>
In-Reply-To: <118056@nixpkgs.nixlore.dev>
References: <118056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118056#issuecomment-810463477
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandro ***@***.***> writes:

>> I think gpl3Only? Really not sure what the differences are, the texts of each license on spdx.org look exactly the same to me...
>
> if the project declares somewhere ``or later``. Most likely this is in source or in the readme, not the license itself.

I did `rg "or later"` and manually scanned through each source, did not
find the phrase "or later" so I think we can assume gpl3Only.

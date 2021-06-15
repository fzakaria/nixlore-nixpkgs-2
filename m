From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dina-font: use fonttosfnt instead of fontforge to generate OTB files
Date: Tue, 15 Jun 2021 16:14:11 +0000
Message-ID: <126955.c861634938@nixpkgs.nixlore.dev>
In-Reply-To: <126955@nixpkgs.nixlore.dev>
References: <126955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126955#issuecomment-861634938
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj do you remember what exactly the Unicode problem you mentioned in 36ca91e was, and if it's still a thing?

It failed completely: if fonttosfnt now manages to produce an output it's already an improvement.

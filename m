From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Wed, 17 Nov 2021 21:15:39 +0000
Message-ID: <129503.c972040983@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-972040983
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do feel these changes are indeed worthwhile and should be rebased once more so we can include them. I've changed my mind over my comment in https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-879178093, given that we probably won't ever get our own meaningful PGO data. And not having PGO when the work has been done right here is disappointing for many users (me included) I'd imagine.

@S-NA Would you mind updating this PR once more?

From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: 2.2.27 -> 2.3.3
Date: Thu, 09 Dec 2021 17:43:01 +0000
Message-ID: <145434.c990074930@nixpkgs.nixlore.dev>
In-Reply-To: <145434@nixpkgs.nixlore.dev>
References: <145434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145434#issuecomment-990074930
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of merging this now that 21.11 is out - or at least making GnuPG 2.3 available as `gnupg23`. 

Have been using a local version of this patch for a couple of months, with smart cards, tpm2 and yubikeys and it works fine for me (except requiring disable-ccid).

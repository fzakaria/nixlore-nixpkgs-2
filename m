From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlopm: init at 0.1.0
Date: Tue, 26 Jul 2022 13:50:35 +0000
Message-ID: <175473.c1195511930@nixpkgs.nixlore.dev>
In-Reply-To: <175473@nixpkgs.nixlore.dev>
References: <175473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175473#issuecomment-1195511930
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RicArch97: Can you build this PR now so we can see if *this* 0.1.0 works (or alternatively just check if you're using the same store path as Ofborg's build)

@arjan-s: If you have the `sha256` present locally it'll ignore the `rev` since it thinks it's already fetched.

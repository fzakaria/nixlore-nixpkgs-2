From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: simplify overriding
Date: Wed, 04 May 2022 22:10:46 +0000
Message-ID: <171586.c1117982077@nixpkgs.nixlore.dev>
In-Reply-To: <171586@nixpkgs.nixlore.dev>
References: <171586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171586#issuecomment-1117982077
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I extracted a bunch of logic in default.nix into a separate go-modules.nix

I'd _very_ strongly prefer that we don't do this, I'd rather keep this as a single file.

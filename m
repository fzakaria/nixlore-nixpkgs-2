From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions to replace grahamofborg-eval
Date: Wed, 07 Oct 2020 16:18:13 +0000
Message-ID: <99722.c705045060@nixpkgs.nixlore.dev>
In-Reply-To: <99722@nixpkgs.nixlore.dev>
References: <99722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99722#issuecomment-705045060
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chat commands are easy to implement with github actions as well. I think there was a PR to add `/build` somewhere by @Kloenk I don't think we can port eval jobs to github without having our own runners as it takes a lot of memory for evaluation.

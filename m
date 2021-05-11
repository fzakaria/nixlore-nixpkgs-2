From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 19:14:58 +0000
Message-ID: <122374.c839028074@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-839028074
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada what do you think of latest commit. I removed the mix-bootstrap script without including build artifacts and symlinked dependencies in the final derivation.

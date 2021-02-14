From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup reports incorrect version
Date: Sun, 14 Feb 2021 18:02:15 +0000
Message-ID: <113124.c778815284@nixpkgs.nixlore.dev>
In-Reply-To: <113124@nixpkgs.nixlore.dev>
References: <113124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113124#issuecomment-778815284
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timestamp is intentionally 1980-01-01 for build reproducibility. We don't have the git commit hash available at build time right now, but I don't find this super important since the actual version number matches up.

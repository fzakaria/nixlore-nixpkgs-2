From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-rosyln 1.38.0
Date: Wed, 26 Jan 2022 19:28:12 +0000
Message-ID: <156410.c1022528243@nixpkgs.nixlore.dev>
In-Reply-To: <156410@nixpkgs.nixlore.dev>
References: <156410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156410#issuecomment-1022528243
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we build msbuild and roslyn from source.  I'm a little unsure how to make the transition to .net 6 cleanly.  Anyone have any advice?  Our msbuild doesn't seem to play nice with .net 6.

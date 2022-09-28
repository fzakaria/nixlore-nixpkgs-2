From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Wed, 28 Sep 2022 13:17:39 +0000
Message-ID: <188187.c1260901180@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1260901180
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess ideally (if/when this gets integrated into nixpkgs), the audio backends would depend on what backends are enabled in the config or be configurable through options.
In the meantime, I think having maximum compatibility in the flake would be best. Or can flakes have options?

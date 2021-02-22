From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] imagemagick: make 7.0 default
Date: Mon, 22 Feb 2021 18:42:12 +0000
Message-ID: <114007.c783587339@nixpkgs.nixlore.dev>
In-Reply-To: <114007@nixpkgs.nixlore.dev>
References: <114007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114007#issuecomment-783587339
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are patches in the cataract git repo to make it work with imagemagick7. Can you look into that?

Yeah, well there was no release for cataract in 10 years, so I doubt there will be one anytime soon. If there is, we can update, but right now I don't think it is worth the effort if we can just use old imagemagick.

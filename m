From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.ipython is failing on x86_64-darwin (master)
Date: Tue, 15 Feb 2022 21:15:00 +0000
Message-ID: <160133.c1040799681@nixpkgs.nixlore.dev>
In-Reply-To: <160133@nixpkgs.nixlore.dev>
References: <160133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160133#issuecomment-1040799681
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might as well disable the tests instead though?

I'm not sure where pbcopy and pbpaste would come from. Maybe they need to be impure buildInputs?

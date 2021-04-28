From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix.gc.automatic`: default to true
Date: Wed, 28 Apr 2021 11:57:41 +0000
Message-ID: <120759.c828394911@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759#issuecomment-828394911
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb2020 I agree that storage is cheap, but I see it more as a quality of life improvement, especially for first time users/first installs: if we assume that almost everyone will turn this on, then why not turn it on by default?

It's probably impossible to know whether the assumption is factually true, but in my anecdotal experience, guiding a few people through NixOS installs, it is.

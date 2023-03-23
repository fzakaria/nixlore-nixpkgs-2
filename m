From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}-unwrapped: init at 112.0b6
Date: Thu, 23 Mar 2023 16:10:02 +0000
Message-ID: <222701.c1481474342@nixpkgs.nixlore.dev>
In-Reply-To: <222701@nixpkgs.nixlore.dev>
References: <222701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222701#issuecomment-1481474342
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And changes to `firefox/common.nix` should go into a separate commit that is prefixed with `buildMozillaMach:` and a proper description of the change and its requirement.

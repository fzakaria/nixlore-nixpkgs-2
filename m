From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/tests/vscodium-wayland: init
Date: Wed, 19 May 2021 19:08:24 +0000
Message-ID: <123680.c844389888@nixpkgs.nixlore.dev>
In-Reply-To: <123680@nixpkgs.nixlore.dev>
References: <123680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123680#issuecomment-844389888
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Offtopic: @Synthetica9 it seems like your comment refers to this very PR, I guess that was not intended?

Somehow imagemagick is rebuilding, but I did a nixpkgs-review and that seemed to pass... Not sure what's happening there. Otherwise, looks good to me. This seems like a good test of the basic functionality.

Edit: after building imagemagick the test works fine :).

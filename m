From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Fri, 09 Apr 2021 04:02:44 +0000
Message-ID: <118461.c816384827@nixpkgs.nixlore.dev>
In-Reply-To: <118461@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#issuecomment-816384827
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see the fail on NixOS via nixpkgs-review.

I think this comment may explain why the same doesn't happen on macOS https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/stdenv/generic/default.nix#L100-L109

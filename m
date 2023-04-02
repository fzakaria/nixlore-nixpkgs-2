From: "sents" <sents@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Chili sddm theme
Date: Sun, 02 Apr 2023 11:17:16 +0000
Message-ID: <224352.c1493302964@nixpkgs.nixlore.dev>
In-Reply-To: <224352@nixpkgs.nixlore.dev>
References: <224352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224352#issuecomment-1493302964
X-GitHub-Login: sents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I'm not sure but maybe there is a better way to have the theme know about `qtgraphicaleffects` than echoing it into `nix-support/propagated-user-env-packages`.

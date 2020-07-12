From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 12 Jul 2020 17:20:16 +0000
Message-ID: <89572.r446895054@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#pullrequestreview-446895054
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As previously mentioned I don't use `unbound` so can't comment on any of that, but I think this module is a great step forward for NixOS modules in general. I can see adopting this type of approach (a single `settings` option with multiple sub options) for programs which have multiple configuration files when it works. Great job @rissson.

@Ma27 given the reviewers and approvers already on this PR I would recommend merge after typo is fixed.

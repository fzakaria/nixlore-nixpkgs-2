From: "yoctocell" <yoctocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 23 Mar 2021 14:32:14 +0000
Message-ID: <113244.c804951592@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-804951592
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying this PR right now, but I don't understand what the
`services.sourcehut.settings.secret-key` refers to, I couldn't find
any reference to it in the official Sourcehut example configs.  The
`srht-keygen` command only seems accept `webhook`, `network` and
`service`.

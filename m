From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Fri, 03 Feb 2023 11:28:01 +0000
Message-ID: <214063.r1282814071@nixpkgs.nixlore.dev>
In-Reply-To: <214063@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#pullrequestreview-1282814071
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine so far, but your missing the release note changes, you can look at the release file here nixos/doc/manual/release-notes/[rl-2305.section.md](http://rl-2305.section.md/) and here is the manual describing the contribution steps. https://nixos.org/manual/nixos/unstable/#chap-contributing

It would also be nice if you could add a Service, you can find examples for that in nixos/modules/services/
I would recommand you look at some other php service

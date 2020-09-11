From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] solc: 0.6.8 -> 0.7.1
Date: Fri, 11 Sep 2020 05:57:38 +0000
Message-ID: <97736.c690892950@nixpkgs.nixlore.dev>
In-Reply-To: <97736@nixpkgs.nixlore.dev>
References: <97736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97736#issuecomment-690892950
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this does not yet fix `slither-analyzer`, which depends on solc, and is also currently broken - working on that, will try to make a PR over the weekend, but it will depend on this.

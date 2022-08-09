From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] railway: 1.8.4 -> 2.0.0
Date: Tue, 09 Aug 2022 14:11:09 +0000
Message-ID: <184987.c1209435293@nixpkgs.nixlore.dev>
In-Reply-To: <184987@nixpkgs.nixlore.dev>
References: <184987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184987#issuecomment-1209435293
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably missing [-X github.com/railwayapp/cli/constants.Version=${version}](https://github.com/railwayapp/cli/blob/master/.goreleaser.yml#L13) ldflags but not regression.

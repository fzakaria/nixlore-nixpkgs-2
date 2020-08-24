From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensu-go-agent: 5.21.1 -> 6.0.0
Date: Mon, 24 Aug 2020 07:48:32 +0000
Message-ID: <96145.c678967516@nixpkgs.nixlore.dev>
In-Reply-To: <96145@nixpkgs.nixlore.dev>
References: <96145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96145#issuecomment-678967516
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that 6.0.0 includes the following breaking change (see [release notes](https://docs.sensu.io/sensu-go/latest/release-notes/#600-release-notes)):
> In binary-only distributions, the web UI is now a standalone product that is no longer distributed inside the sensu-backend binary. See the Sensu Go Web repository for more information.

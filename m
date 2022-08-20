From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: fix units starting with dash not being able to reload
Date: Sat, 20 Aug 2022 10:26:17 +0000
Message-ID: <186503.r1079494337@nixpkgs.nixlore.dev>
In-Reply-To: <186503@nixpkgs.nixlore.dev>
References: <186503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186503#pullrequestreview-1079494337
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a minor nickpick: The change adds a couple of extra newlines to the test file, since they are not relevant for the change I'd prefer if they were not included in the PR.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spire: 1.2.3 -> 1.3.1
Date: Tue, 14 Jun 2022 02:16:04 +0000
Message-ID: <177472.c1154634249@nixpkgs.nixlore.dev>
In-Reply-To: <177472@nixpkgs.nixlore.dev>
References: <177472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177472#issuecomment-1154634249
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would squash the 3 update commits into just 1. I could see the value in having 3 separate commits if there were potential regressions, but we don't have any nixosTests associated with spire yet.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sundials: fix download URL and hash
Date: Sun, 06 Jun 2021 00:03:19 +0000
Message-ID: <125316.c855312975@nixpkgs.nixlore.dev>
In-Reply-To: <125316@nixpkgs.nixlore.dev>
References: <125316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125316#issuecomment-855312975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps `fetchFromGitHub` is more appropriate?

We can't use that because we download a release asset.

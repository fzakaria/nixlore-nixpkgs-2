From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: fixes for prefixed pkg-config
Date: Tue, 21 Jun 2022 16:25:22 +0000
Message-ID: <176952.c1161980187@nixpkgs.nixlore.dev>
In-Reply-To: <176952@nixpkgs.nixlore.dev>
References: <176952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176952#issuecomment-1161980187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have enough trouble with upstream pc and cmake files not using the correct variables. We don't need to add the configure/build system to it.

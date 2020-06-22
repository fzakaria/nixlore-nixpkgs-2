From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: openafs-1.6.23: 3 advisories [7.5]
Date: Mon, 22 Jun 2020 17:41:32 +0000
Message-ID: <90927.c647676313@nixpkgs.nixlore.dev>
In-Reply-To: <90927@nixpkgs.nixlore.dev>
References: <90927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90927#issuecomment-647676313
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative idea: Go with only openafs 1.8 on master and upgrade to openafs 1.6.24 on NixOS 20.03. This way, user must migrate to 1.8 when upgrading to NixOS 20.09 which is the only sensible action security wise.

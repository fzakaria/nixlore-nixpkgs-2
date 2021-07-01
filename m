From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes.addons.dns: make corefile configurable
Date: Thu, 01 Jul 2021 19:30:13 +0000
Message-ID: <128886.c872497134@nixpkgs.nixlore.dev>
In-Reply-To: <128886@nixpkgs.nixlore.dev>
References: <128886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128886#issuecomment-872497134
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saschagrunert @johanot Could you review this PR, please?  It makes the coredns configuration customizable in the kubernetes addon.  I don't think it should have any effect on existing users.

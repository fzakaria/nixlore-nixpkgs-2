From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.16.3 -> 1.16.4
Date: Tue, 15 Mar 2022 20:29:02 +0000
Message-ID: <164171.c1068438185@nixpkgs.nixlore.dev>
In-Reply-To: <164171@nixpkgs.nixlore.dev>
References: <164171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164171#issuecomment-1068438185
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 @kolaente @disassembler With go1.18 being released, the patch included here bumps a dep so Gitea can be built on go 1.18.

Although as this PR fixes multiple CVEs (waiting on assignment of them still) please review when possible.

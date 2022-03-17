From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.16.3 -> 1.16.4
Date: Thu, 17 Mar 2022 08:20:21 +0000
Message-ID: <164171.c1070525008@nixpkgs.nixlore.dev>
In-Reply-To: <164171@nixpkgs.nixlore.dev>
References: <164171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164171#issuecomment-1070525008
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@techknowlogick thanks!

Do you want to take care of the backport? If the relevant patches apply on 1.15 on 21.11 that'd be perfect. If the CVEs are important enough (and 1.15 is also affected), I think it's also OK to backport 1.16 to 21.11.

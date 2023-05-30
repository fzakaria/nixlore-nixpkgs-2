From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-corelibs: set NIX_COREFOUNDATION_RPATH in a hook
Date: Tue, 30 May 2023 17:38:54 +0000
Message-ID: <234861.c1568821239@nixpkgs.nixlore.dev>
In-Reply-To: <234861@nixpkgs.nixlore.dev>
References: <234861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234861#issuecomment-1568821239
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Sorry about that. I pushed a commit that makes this self-contained. This PR should address the cross issue properly now independently of the rework PR (which is blocked by #234859).

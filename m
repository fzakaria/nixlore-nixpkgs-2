From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Wed, 08 Dec 2021 18:37:06 +0000
Message-ID: <145952.c989080555@nixpkgs.nixlore.dev>
In-Reply-To: <145952@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952#issuecomment-989080555
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#147077 is now done, would appreciate a look.

@roberth I think having a faster code path for `n = 1` should also be doable in #147077's implementation

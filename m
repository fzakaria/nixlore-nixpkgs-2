From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Murmur can't read generated acme keys in 20.09
Date: Wed, 28 Oct 2020 22:48:01 +0000
Message-ID: <101980.c718252078@nixpkgs.nixlore.dev>
In-Reply-To: <101980@nixpkgs.nixlore.dev>
References: <101980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101980#issuecomment-718252078
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for giving murmur a proper gid, stuff definitely shouldn't be running as nogroup anyway.

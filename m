From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dm-tree: fix gcc11 build due to abseil-cpp version mismatch
Date: Wed, 20 Apr 2022 18:02:10 +0000
Message-ID: <169463.c1104254655@nixpkgs.nixlore.dev>
In-Reply-To: <169463@nixpkgs.nixlore.dev>
References: <169463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169463#issuecomment-1104254655
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh seems like awscli2 is building fine on current master (09a02d7e6593d7d38cbdc3757e17c9c5af6a9ba6). maybe try rebasing onto that commit?

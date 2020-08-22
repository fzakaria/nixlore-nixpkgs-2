From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Sat, 22 Aug 2020 03:20:56 +0000
Message-ID: <95824.c678586509@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-678586509
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the h5py bump is the cause of a lot of the regressions for python2, but I don't really care about keep python2 green...

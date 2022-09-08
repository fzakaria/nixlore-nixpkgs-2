From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 1.5 -> 1.6
Date: Thu, 08 Sep 2022 07:24:04 +0000
Message-ID: <190183.c1240329581@nixpkgs.nixlore.dev>
In-Reply-To: <190183@nixpkgs.nixlore.dev>
References: <190183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190183#issuecomment-1240329581
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove `fetchpatch` from inputs, it seems it isn't used anymore

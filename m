From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/sources: remove 2 usages of toString on a path which will be read using fileContents
Date: Fri, 18 Nov 2022 06:41:54 +0000
Message-ID: <199812.c1319611070@nixpkgs.nixlore.dev>
In-Reply-To: <199812@nixpkgs.nixlore.dev>
References: <199812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199812#issuecomment-1319611070
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/actions/runs/3494613825/jobs/5850544462

This PR seems to have broken nixpkgs manual build. 

https://hydra.nixos.org/build/199090592/nixlog/1

It's blocking nixpkgs-unstable.

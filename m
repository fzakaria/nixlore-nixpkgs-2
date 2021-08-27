From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: bluespec: unstable-2021.03.29 -> 2021.07
Date: Fri, 27 Aug 2021 20:34:02 +0000
Message-ID: <135711.c907461344@nixpkgs.nixlore.dev>
In-Reply-To: <135711@nixpkgs.nixlore.dev>
References: <135711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135711#issuecomment-907461344
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I'll update the PR:
 - keep `check-smoke` by default as it provides some coverage
 - remove the `longTest` goop 
 
 And I'll start work on porting the changes I had to a separate repo for getting the testsuite working, and work on upstreaming the testsuite changes

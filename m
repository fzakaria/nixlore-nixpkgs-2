From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Mon, 13 Mar 2023 00:11:55 +0000
Message-ID: <220435.c1465340582@nixpkgs.nixlore.dev>
In-Reply-To: <220435@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435#issuecomment-1465340582
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this is basically the same as having a `stdenv.isCross` which we decided against, so at least the argument of consistency applies.

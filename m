From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyyaml: 5.4.1.1 -> 6.0
Date: Sat, 11 Dec 2021 18:52:12 +0000
Message-ID: <145807.c991747239@nixpkgs.nixlore.dev>
In-Reply-To: <145807@nixpkgs.nixlore.dev>
References: <145807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145807#issuecomment-991747239
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda your patch fixes build for me. The caveat is that I did not runtime-test it. I only noticed `awscli` build failure when checked unrelated changes locally.

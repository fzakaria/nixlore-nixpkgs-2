From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.39.4 -> 3.40.0
Date: Tue, 13 Dec 2022 21:10:08 +0000
Message-ID: <201550.c1349693311@nixpkgs.nixlore.dev>
In-Reply-To: <201550@nixpkgs.nixlore.dev>
References: <201550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201550#issuecomment-1349693311
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi in cases like this consider adding the broken package to this package's `passthru.tests`.

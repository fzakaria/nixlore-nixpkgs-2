From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysaml2: 5.0.0 -> 6.5.1, addressing CVE-2021-21238 & CVE-2021-21239
Date: Mon, 01 Feb 2021 23:06:10 +0000
Message-ID: <111511.c771223363@nixpkgs.nixlore.dev>
In-Reply-To: <111511@nixpkgs.nixlore.dev>
References: <111511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111511#issuecomment-771223363
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what we're going to do about stable - the CVE-2021-21239 patch applies (and its tests pass), but I don't think getting the CVE-2021-21238 patch working is realistic.

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.4.0 -> 5.5.0
Date: Sat, 17 Sep 2022 21:45:38 +0000
Message-ID: <191628.c1250145163@nixpkgs.nixlore.dev>
In-Reply-To: <191628@nixpkgs.nixlore.dev>
References: <191628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191628#issuecomment-1250145163
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. I've managed to get the patch for CVE-2022-38152 applying happily & tests passing with a few adjustments.

But CVE-2022-38153 is a different story. Big, complex patch.

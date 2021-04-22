From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sphinx-serve: init at 1.0.1
Date: Thu, 22 Apr 2021 19:21:18 +0000
Message-ID: <120045.c825121750@nixpkgs.nixlore.dev>
In-Reply-To: <120045@nixpkgs.nixlore.dev>
References: <120045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120045#issuecomment-825121750
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this package contain a binary which could use a top level entry?

@SuperSandro2000 Indeed it does, but I refrained from exposing it, because sphinx itself also has no top level entry. But I can change that too, to be consistent.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *: sha256 = sha256-.. => hash = sha256-..
Date: Mon, 08 Feb 2021 12:33:37 +0000
Message-ID: <112388.c775115603@nixpkgs.nixlore.dev>
In-Reply-To: <112388@nixpkgs.nixlore.dev>
References: <112388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112388#issuecomment-775115603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks easy updates for people not using sri hashes.

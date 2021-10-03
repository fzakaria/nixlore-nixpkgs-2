From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make setgid wrappers root-owned
Date: Sun, 03 Oct 2021 12:43:00 +0000
Message-ID: <140359.r769583066@nixpkgs.nixlore.dev>
In-Reply-To: <140359@nixpkgs.nixlore.dev>
References: <140359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140359#pullrequestreview-769583066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Should we add an assert that forbids owner nobody when setgid is set?

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>

From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: init at 1.8.0
Date: Sun, 19 Feb 2023 20:28:41 +0000
Message-ID: <217135.c1436085531@nixpkgs.nixlore.dev>
In-Reply-To: <217135@nixpkgs.nixlore.dev>
References: <217135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217135#issuecomment-1436085531
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned out to be a firewall issue: disabling all firewalling makes it work in both directions NixOS<->iOS!

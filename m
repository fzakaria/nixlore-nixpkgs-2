From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Fri, 11 Mar 2022 01:22:51 +0000
Message-ID: <163082.r906669770@nixpkgs.nixlore.dev>
In-Reply-To: <163082@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#pullrequestreview-906669770
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome :rocket: The module is good to go.

I don't normally review packages... You need to replace `{ pkgs, ` in your package with `{ python3, `, though.

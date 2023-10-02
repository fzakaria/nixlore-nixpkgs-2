From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Mon, 02 Oct 2023 23:12:42 +0000
Message-ID: <257932.c1743900407@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1743900407
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brotherdust just to be sure, could you use nixpkgs/master directly instead of the overlay and update your flake lock and just build it to check if the output looks different?

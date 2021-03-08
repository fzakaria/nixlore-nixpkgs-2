From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.18.2 -> 0.19.3
Date: Mon, 08 Mar 2021 19:07:00 +0000
Message-ID: <115025.c792999324@nixpkgs.nixlore.dev>
In-Reply-To: <115025@nixpkgs.nixlore.dev>
References: <115025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115025#issuecomment-792999324
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Updated to 0.19.2. Let's see if I have to update it again to 0.19.3...

I removed the `allGrammars` attribute I added for #115071. Instead, I created #115445, I think that's a better way to manage the grammars

From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: 2022.1.14-trento-4 -> 2022.2.14-trento
Date: Mon, 31 Jan 2022 01:42:50 +0000
Message-ID: <155130.c1025303697@nixpkgs.nixlore.dev>
In-Reply-To: <155130@nixpkgs.nixlore.dev>
References: <155130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155130#issuecomment-1025303697
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@psydvl You're right. Redone the test:

1) `rm -r ~/.local/share/bottles`
2) Created an empty gaming bottle

Which worked without problems.

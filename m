From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 23.1.4 -> 23.2.6, 22.3 -> 22.3.4.16, 21.3.8.3 -> 21.3.8.21
Date: Sun, 28 Feb 2021 20:06:21 +0000
Message-ID: <114589.c787513753@nixpkgs.nixlore.dev>
In-Reply-To: <114589@nixpkgs.nixlore.dev>
References: <114589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114589#issuecomment-787513753
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error happens on `master`, huh. I added a commit to add `WebKit`, which fixed `erlangR22` for me.

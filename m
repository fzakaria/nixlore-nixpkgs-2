From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Sun, 24 Oct 2021 08:48:17 +0000
Message-ID: <141189.c950285763@nixpkgs.nixlore.dev>
In-Reply-To: <141189@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#issuecomment-950285763
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out: I can simply make the callback `async` :facepalm:. Everything should be working fine now.

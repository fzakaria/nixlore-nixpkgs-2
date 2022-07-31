From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Sun, 31 Jul 2022 18:55:55 +0000
Message-ID: <183613.c1200479836@nixpkgs.nixlore.dev>
In-Reply-To: <183613@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#issuecomment-1200479836
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why bind to `0.0.0.0` instead of `127.0.0.1`? This seems like a step back from a security point of view.

From: "roman" <roman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Tue, 17 Jan 2023 19:56:41 +0000
Message-ID: <210256.c1385972510@nixpkgs.nixlore.dev>
In-Reply-To: <210256@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#issuecomment-1385972510
X-GitHub-Login: roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @AndersonTorres, I've learned quite a lot with this review, I pushed new changes (ran `nixpkgs-fmt` instead of `alejandra`) and did the excellent recommendations regarding calling pre/post hooks on the phases and using the `checkInputs`, all in all, great learnings

From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairomm_1_16: fix darwin build
Date: Sat, 15 May 2021 19:00:43 +0000
Message-ID: <123020.c841709130@nixpkgs.nixlore.dev>
In-Reply-To: <123020@nixpkgs.nixlore.dev>
References: <123020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123020#issuecomment-841709130
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I pushed a commit that disables tests on Darwin only, with a comment.

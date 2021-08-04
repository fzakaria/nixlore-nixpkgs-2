From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 04 Aug 2021 02:18:05 +0000
Message-ID: <132490.c892306978@nixpkgs.nixlore.dev>
In-Reply-To: <132490@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#issuecomment-892306978
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi thank you for the comment.
I tried removing one commit that included named ref, and the test pass now.
I'll do more experimentation to see if I was just unlucky. I have some other PR that have the same failures, I'll try to force push to trigger the evaluation again.

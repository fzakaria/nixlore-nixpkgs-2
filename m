From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Fix build with icu 69
Date: Fri, 30 Apr 2021 16:41:34 +0000
Message-ID: <120997.c830219400@nixpkgs.nixlore.dev>
In-Reply-To: <120997@nixpkgs.nixlore.dev>
References: <120997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120997#issuecomment-830219400
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message isn't really accurate -- you're not fixing the build with icu 69, you're pinning to icu 68.

How about "nodejs: fix build by pinning icu" or something?

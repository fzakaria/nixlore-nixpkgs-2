From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] waf: fix cross-compilation
Date: Thu, 07 Sep 2023 21:17:13 +0000
Message-ID: <252874.c1710781613@nixpkgs.nixlore.dev>
In-Reply-To: <252874@nixpkgs.nixlore.dev>
References: <252874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252874#issuecomment-1710781613
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi  

no mention of waf in the strace so that should be a separate issue

i rebased this branch on to 872e54e9e72665421ba81327780313b915272a8b (staging on sep6) and it worked but now rebasing on to 6f51712ed392baa5bd96f567864ce6b5dbbbd0cf it fails

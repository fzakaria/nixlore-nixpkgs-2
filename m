From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: build with openssl_legacy
Date: Sat, 29 Apr 2023 19:29:57 +0000
Message-ID: <228787.c1528856433@nixpkgs.nixlore.dev>
In-Reply-To: <228787@nixpkgs.nixlore.dev>
References: <228787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228787#issuecomment-1528856433
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin thanks for pointing me at that tracking issue. I didn't know about `openssl_legacy` yet, and it turns out `burp` seems to work just fine with it. I've updated this PR accordingly, so it's ready to be reviewed again.

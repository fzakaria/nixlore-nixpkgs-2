From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3629
Date: Mon, 22 Feb 2021 16:28:30 +0000
Message-ID: <112909.c783498610@nixpkgs.nixlore.dev>
In-Reply-To: <112909@nixpkgs.nixlore.dev>
References: <112909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112909#issuecomment-783498610
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we were a bit prompt to update the vscode package.

Wouldn't it be better if we had a policy to make sure that if one wants to update vscode, he should make sure that at least a minimal set of key companion extensions still work with it, ideally all.

This is the same as making sure that a library's dependee packages still work.

From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: add `fixup-yarn-lock` command to fixup a yarn.lock
Date: Mon, 20 Mar 2023 18:46:06 +0000
Message-ID: <214062.c1476757061@nixpkgs.nixlore.dev>
In-Reply-To: <214062@nixpkgs.nixlore.dev>
References: <214062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214062#issuecomment-1476757061
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would name the file that contains urlToName function `common.js` so that it is obvious it is used by both scripts

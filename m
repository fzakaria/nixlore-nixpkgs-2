From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: remove default sourceExecutableName
Date: Thu, 05 Aug 2021 22:00:08 +0000
Message-ID: <132788.c893835079@nixpkgs.nixlore.dev>
In-Reply-To: <132788@nixpkgs.nixlore.dev>
References: <132788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132788#issuecomment-893835079
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `sourceExecutableName` was added recently though I'm not sure about it's purpose, if it's just `code` -> `code-insiders` you can just use `executableName`.

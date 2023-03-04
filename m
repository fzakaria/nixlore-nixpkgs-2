From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.2 -> 1.8.0
Date: Sat, 04 Mar 2023 07:08:57 +0000
Message-ID: <219450.c1454589096@nixpkgs.nixlore.dev>
In-Reply-To: <219450@nixpkgs.nixlore.dev>
References: <219450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219450#issuecomment-1454589096
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> node2nix resolves to analytics-node@5.2.0, however it's a deprecated version in npmjs.

Per https://github.com/mongodb-js/mongosh/blob/9cf53bc336c79e505cf034bf5e6f3b3b3796cf25/packages/cli-repl/package-lock.json#L12, It seems reasonable.

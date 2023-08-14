From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6: installCheckPhase .bazelversion override
Date: Mon, 14 Aug 2023 10:26:33 +0000
Message-ID: <245860.c1677071254@nixpkgs.nixlore.dev>
In-Reply-To: <245860@nixpkgs.nixlore.dev>
References: <245860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245860#issuecomment-1677071254
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should remove the `.bazelversion` file instead, that seems simpler and addresses a lower cause in the stack.

updated the PR. darwin checks fail but look unrelated

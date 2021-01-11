From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8: 8u261 -> 8u271
Date: Mon, 11 Jan 2021 23:04:56 +0000
Message-ID: <109055.c758280089@nixpkgs.nixlore.dev>
In-Reply-To: <109055@nixpkgs.nixlore.dev>
References: <109055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109055#issuecomment-758280089
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason like security patches why we should port this to stable?

not afaict. However, outdated version cannot be found on the internet, so it's basically unusable if you haven't installed it already. There's also precedent for backporting at 9659dbd518cc3f3e4d8877f478ca4ccb82fd0869.

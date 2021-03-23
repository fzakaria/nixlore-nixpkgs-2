From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.java: fix versionAtLeast invocation
Date: Tue, 23 Mar 2021 01:07:26 +0000
Message-ID: <117291.c804507833@nixpkgs.nixlore.dev>
In-Reply-To: <117291@nixpkgs.nixlore.dev>
References: <117291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117291#issuecomment-804507833
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit confused. So now `broken` will get set to true if `jdk.version >= 11`, right? Maybe `versionOlder`?

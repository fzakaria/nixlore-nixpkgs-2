From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valentina: downgrade qt to 5.12
Date: Mon, 10 May 2021 17:19:22 +0000
Message-ID: <122211.c836996324@nixpkgs.nixlore.dev>
In-Reply-To: <122211@nixpkgs.nixlore.dev>
References: <122211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122211#issuecomment-836996324
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> v0.7.x is for test builds. Should we maintain both versions, newer only or stable only?

:+1: for noticing this. That's a good question and I don't have a strong opinion, there's not even a strong consensus among other repos https://repology.org/project/valentina/versions .

cc @jfrankenau maintainer for an opinion. I think that if the update doesn't introduce too many changes we should update it to what upstream considers as unstable yet.

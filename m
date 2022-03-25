From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: replace defunct git://github.com urls with https://
Date: Fri, 25 Mar 2022 10:24:20 +0000
Message-ID: <165691.c1078877381@nixpkgs.nixlore.dev>
In-Reply-To: <165691@nixpkgs.nixlore.dev>
References: <165691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165691#issuecomment-1078877381
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For matrix-appservice-discord the ./generate.sh script failes because upstreams specifies some dependencies with git://giithub.com links.
@pacien are you involved in the upstream and can easily fix that?

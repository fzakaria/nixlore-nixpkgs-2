From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: replace defunct git://github.com urls with https://
Date: Fri, 25 Mar 2022 13:08:16 +0000
Message-ID: <165691.c1079011300@nixpkgs.nixlore.dev>
In-Reply-To: <165691@nixpkgs.nixlore.dev>
References: <165691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165691#issuecomment-1079011300
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucc wrote:
> For matrix-appservice-discord the ./generate.sh script failes because
> upstreams specifies some dependencies with git://giithub.com links. @pacien
> are you involved in the upstream and can easily fix that?

Upstream PR: https://github.com/Half-Shot/matrix-appservice-discord/pull/777

This however is very unlikely to get merged soon, as the project has been
inactive for quite a while.

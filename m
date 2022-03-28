From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: replace defunct git://github.com urls with https://
Date: Mon, 28 Mar 2022 10:25:58 +0000
Message-ID: <165691.r922931993@nixpkgs.nixlore.dev>
In-Reply-To: <165691@nixpkgs.nixlore.dev>
References: <165691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165691#pullrequestreview-922931993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I dropped all changes to nodePackages which means this should be no-opt now.

LGTM, going to merge when ofborg is done since it is only a protocol change and nothing about the hashes should change.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>

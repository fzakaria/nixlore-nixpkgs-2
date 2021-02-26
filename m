From: "justinwoo" <justinwoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.13.8 -> 0.14.0
Date: Fri, 26 Feb 2021 08:10:58 +0000
Message-ID: <114435.c786484335@nixpkgs.nixlore.dev>
In-Reply-To: <114435@nixpkgs.nixlore.dev>
References: <114435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114435#issuecomment-786484335
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout As someone who maintained purescript package sets in the past for years I would say that there's really never been any care about if a release has a working package set or not. Considering still that the main way PureScript is used is Bower, vendored dependencies, or some form of pinning bower dependencies, I don't think you need to wait on merging this change.

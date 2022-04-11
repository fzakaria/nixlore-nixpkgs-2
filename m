From: "michzappa" <michzappa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f1viewer: 2.6.2 -> 2.7.0
Date: Mon, 11 Apr 2022 00:04:37 +0000
Message-ID: <168180.r937364007@nixpkgs.nixlore.dev>
In-Reply-To: <168180@nixpkgs.nixlore.dev>
References: <168180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168180#pullrequestreview-937364007
X-GitHub-Login: michzappa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a big breaking change for the application since F1TV changed how they handle authentication on their API, but I don't think that is nixpkg's problem as such. It builds and works for me.

Reviewed-by: michzappa <michzappa@users.noreply.github.com>

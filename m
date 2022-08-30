From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Tue, 30 Aug 2022 08:27:46 +0000
Message-ID: <188843.r1089863071@nixpkgs.nixlore.dev>
In-Reply-To: <188843@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#pullrequestreview-1089863071
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM in general, and I think it's nice to be able to declare a superuser. The thing is, i don't think we do that for (m?)any other django apps in nixpkgs. But as I am just the maintainer of this service and can't merge it myself anyway so I leave this to a nixpkgs committer to decide ;)

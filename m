From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] friture: 0.47 -> 0.48, add myself as maintainer
Date: Thu, 30 Sep 2021 15:12:11 +0000
Message-ID: <140036.r768001503@nixpkgs.nixlore.dev>
In-Reply-To: <140036@nixpkgs.nixlore.dev>
References: <140036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140036#pullrequestreview-768001503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Always use substituteInPlace for simple version relaxes to create less patch updates and apply conflicts.

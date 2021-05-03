From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Mon, 03 May 2021 15:39:38 +0000
Message-ID: <120940.c831347587@nixpkgs.nixlore.dev>
In-Reply-To: <120940@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#issuecomment-831347587
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 made proposed changes other than `network-online.target` requirement, since I would argue it's "more correct" to require it even if it strictly shouldn't be necessary.

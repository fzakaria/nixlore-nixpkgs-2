From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch-ui: fix events table and notifications
Date: Sun, 05 Jun 2022 15:56:13 +0000
Message-ID: <175954.r996018145@nixpkgs.nixlore.dev>
In-Reply-To: <175954@nixpkgs.nixlore.dev>
References: <175954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175954#pullrequestreview-996018145
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great to have the imports fix - sad that we didn't notice that.

I think the pyasn workaround could use some improvements, but since this PR fixes an important problem and @onny, pyasn's maintainer, already approved this PR, I think it's OK to merge this and make any improvements as follow-up PR's.

Reviewed-by: raboof <raboof@users.noreply.github.com>

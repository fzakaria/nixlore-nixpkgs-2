From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: update patches
Date: Thu, 18 Nov 2021 16:27:25 +0000
Message-ID: <146463.c973028602@nixpkgs.nixlore.dev>
In-Reply-To: <146463@nixpkgs.nixlore.dev>
References: <146463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146463#issuecomment-973028602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About merging this to master with the rebuild amount: this would only be possible if it would include a very high severity CV or bug that needs to be patched asap and is or likely is to be exploited in the wild with very high damage. For example if something gets a CVE of 10.0 we could justify it. This can of course be expanded and if there is a good argument Something can be always merged to master which I don't see here.

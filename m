From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: fix CVE-2021-23336
Date: Sat, 03 Apr 2021 15:24:35 +0000
Message-ID: <118403.r627465227@nixpkgs.nixlore.dev>
In-Reply-To: <118403@nixpkgs.nixlore.dev>
References: <118403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118403#pullrequestreview-627465227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Be prepared to patch up failing packages that are still in use.

Python2 package are in a broken state anyway and regularly break üackages that still rely on them like nixops. Also from the issue it is not clear what will be broken.

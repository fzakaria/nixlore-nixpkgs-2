From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] threema-desktop: 1.2.31 -> 1.2.36
Date: Mon, 18 Sep 2023 19:48:26 +0000
Message-ID: <255899.c1724269213@nixpkgs.nixlore.dev>
In-Reply-To: <255899@nixpkgs.nixlore.dev>
References: <255899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255899#issuecomment-1724269213
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the security label since really this is a cleanup (and it confirms that nothing was using that bundled electron) - I've checked off threema-desktop in the libwebp CVE tracking. Thanks!

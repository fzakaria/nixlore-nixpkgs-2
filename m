From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: 0.36 -> 0.36.1
Date: Fri, 12 Feb 2021 15:36:55 +0000
Message-ID: <112710.c778267337@nixpkgs.nixlore.dev>
In-Reply-To: <112710@nixpkgs.nixlore.dev>
References: <112710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112710#issuecomment-778267337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this is 0.32 that fails, is that correct? If that's the only failure, we can ignore that as it would have failed before as well.

Crystal has a dependency on previous versions so crystal on darwin would be broken.

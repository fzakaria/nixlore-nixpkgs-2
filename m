From: "sebkur" <sebkur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: init at 0.2.1-beta
Date: Fri, 17 Feb 2023 10:37:49 +0000
Message-ID: <157291.c1434450706@nixpkgs.nixlore.dev>
In-Reply-To: <157291@nixpkgs.nixlore.dev>
References: <157291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157291#issuecomment-1434450706
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny I'm a briar-desktop dev and just had a chat with a user trying to run the briar-desktop jar directly on NixOS instead of installing your package here. I see you've added this workaround for this:

> It's now possible to execute and run briar. Unfortunately it is shipping it's own tor-binary so we need to patch it somehow

Could you maybe explain or point me to a resource explaining why we cannot run our own tor binary on NixOS? Thanks!

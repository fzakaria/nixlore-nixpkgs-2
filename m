From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] cachix-agent: add host
Date: Mon, 12 Sep 2022 14:40:18 +0000
Message-ID: <190846.c1243844659@nixpkgs.nixlore.dev>
In-Reply-To: <190846@nixpkgs.nixlore.dev>
References: <190846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190846#issuecomment-1243844659
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:)

the type fix will have to go to unstable too probably, otherwise the module will probably break a lot unless host is set everywhere (in which case we probably wouldn't want to have a default anyway?)

From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: mark packages as broken when generating package sets
Date: Sat, 25 Sep 2021 21:18:26 +0000
Message-ID: <139312.c927184160@nixpkgs.nixlore.dev>
In-Reply-To: <139312@nixpkgs.nixlore.dev>
References: <139312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139312#issuecomment-927184160
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, I'll take a look at it. My priority atm is to get the current
tree in a more robust state where we have regular automatic updates and
hydra builds. We're not too far off this and I can take a look at
refactoring using other frameworks afterwards.

Good suggestion to mention where overrides go, I'll add a section to the
docs.

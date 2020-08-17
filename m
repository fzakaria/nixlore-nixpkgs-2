From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Mon, 17 Aug 2020 07:03:00 +0000
Message-ID: <94442.c674700792@nixpkgs.nixlore.dev>
In-Reply-To: <94442@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#issuecomment-674700792
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but this is just bikeshedding at this point. The FHSEnv infrastructure is in need of a refactoring but that's *WAY* out of scope for this PR.

Feel free to commit that stuff yourself (the branch is open) but honestly, it'd be better put in a separate PR. *After* we have deprecated chrootenv ideally.

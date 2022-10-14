From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Fri, 14 Oct 2022 08:40:56 +0000
Message-ID: <195416.c1278683327@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1278683327
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is overriding Mepos default script really a usecase many users have? In
that case, should we maybe provide an additional env variable for
overriding, something like MEPO_PATH or MEPO_SCRIPTS? maybe we could
even ask upstream to support this kind of setup.

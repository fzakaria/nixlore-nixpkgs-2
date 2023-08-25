From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: add DB, DB_NAME and support for several _FILE options
Date: Fri, 25 Aug 2023 09:01:45 +0000
Message-ID: <251323.r1595265828@nixpkgs.nixlore.dev>
In-Reply-To: <251323@nixpkgs.nixlore.dev>
References: <251323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251323#pullrequestreview-1595265828
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! 

Added a comment inline, but I otherwise this seems sensible to me. Not sure whether we have some kind of policy about which options we declare explicitly vs using cfg.settings, but as the latter still works i see no harm.

Reviewed-by: phaer <phaer@users.noreply.github.com>

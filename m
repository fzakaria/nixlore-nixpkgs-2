From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 07 Jun 2020 07:52:46 +0000
Message-ID: <89388.c640173330@nixpkgs.nixlore.dev>
In-Reply-To: <89388@nixpkgs.nixlore.dev>
References: <89388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89388#issuecomment-640173330
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we not deliver staging-next as is, and go for the next cycle with the fix? It means cross is broken temporarily but it would save another rebuild.

edit:
note a large part of current staging is built already for `python-unstable` job.

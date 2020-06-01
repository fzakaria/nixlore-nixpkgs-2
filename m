From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_13: fix julia_13 missing Lib of lapack.
Date: Mon, 01 Jun 2020 20:54:59 +0000
Message-ID: <89270.c637096660@nixpkgs.nixlore.dev>
In-Reply-To: <89270@nixpkgs.nixlore.dev>
References: <89270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89270#issuecomment-637096660
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OfBorg evaluation of this PR with tests fails: https://github.com/NixOS/nixpkgs/pull/89270/checks?check_run_id=725656788. Looks OfBorg build was against julia, not julia_13. Is that the one you meant to build/fix? 
@GrahamcOfBorg build julia_13

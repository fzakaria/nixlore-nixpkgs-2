From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.03] Backport of nixpart0 fixes against glibc >= 2.28
Date: Thu, 11 Jun 2020 11:19:48 +0000
Message-ID: <90064.c642579338@nixpkgs.nixlore.dev>
In-Reply-To: <90064@nixpkgs.nixlore.dev>
References: <90064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90064#issuecomment-642579338
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be able to use `git cherry-pick -x` for the commits to record where they originated from (https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches)? Otherwise LGTM.

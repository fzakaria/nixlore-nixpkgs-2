From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gettext: 0.21 -> 0.21.1"
Date: Thu, 01 Jun 2023 16:01:58 +0000
Message-ID: <235398.c1572327103@nixpkgs.nixlore.dev>
In-Reply-To: <235398@nixpkgs.nixlore.dev>
References: <235398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235398#issuecomment-1572327103
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's a good idea, looking at https://repology.org/project/gettext/information.

Can you elaborate why it's not a good idea? It's an intermediate fix to unblock (unrelated) PRs to staging, we can re-roll a 0.21.1 bump once someone gets to it.

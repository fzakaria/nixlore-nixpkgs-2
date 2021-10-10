From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 4.2.1 -> 4.3.0
Date: Sun, 10 Oct 2021 21:15:56 +0000
Message-ID: <141090.c939554287@nixpkgs.nixlore.dev>
In-Reply-To: <141090@nixpkgs.nixlore.dev>
References: <141090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141090#issuecomment-939554287
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM. Haven't found time to test this yet. Upstream appears to have enabled -Werror by default, which I'd like to have disabled to decrease the burden for compiler upgrades. Otherwise changelog looks ok too.

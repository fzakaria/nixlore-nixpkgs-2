From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdeApplications: 20.08.1 -> 20.08.2
Date: Fri, 30 Oct 2020 05:46:03 +0000
Message-ID: <101906.c719220168@nixpkgs.nixlore.dev>
In-Reply-To: <101906@nixpkgs.nixlore.dev>
References: <101906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101906#issuecomment-719220168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No strong objections. Considering this change is smaller then mine, and that @ttuegel is not that responsive regarding it, and the fact it doesn't conflict much and doesn't relate much to mine, it'd be better not to wait with this PR.

I do tend to think that probably 20.08.2 has better qt5.15 support that's why it'd be better to put these changes there, but merging these changes alone will probably not make things worse.

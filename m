From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: 1.19.5 -> 1.19.6
Date: Fri, 17 Feb 2023 14:27:28 +0000
Message-ID: <216379.c1434724436@nixpkgs.nixlore.dev>
In-Reply-To: <216379@nixpkgs.nixlore.dev>
References: <216379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216379#issuecomment-1434724436
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the problem is visibility in general then.

- Maybe maintainers need to up visibility by adding the `1.severity: security` tag for this kinda change? Would that increase visibility for the security triage room?
- Staging room could use some sort of brief heads up (maybe a room notice?) to make it more obvious when staging is about to start? I realize now that there was a comment stating it was started, but as a newcomer to the process (and room) - it didn't stand out to me (even when I was explicitly looking for it).

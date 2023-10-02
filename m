From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aliases: cleanup throws from before 2023-01-01
Date: Mon, 02 Oct 2023 17:01:51 +0000
Message-ID: <258462.c1743414793@nixpkgs.nixlore.dev>
In-Reply-To: <258462@nixpkgs.nixlore.dev>
References: <258462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258462#issuecomment-1743414793
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with 'we need to have a warning first' since we don't have infrastructure and that shouldn't cause stagnation in cleaning up. This process is good enough for now to at least be able to do cleanups. I do agree with aliases in 1 release, then throws in the next, then removal.

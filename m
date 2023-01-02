From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker: init at 1.22.1226
Date: Mon, 02 Jan 2023 19:01:17 +0000
Message-ID: <205172.c1369148679@nixpkgs.nixlore.dev>
In-Reply-To: <205172@nixpkgs.nixlore.dev>
References: <205172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205172#issuecomment-1369148679
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind about my last comment. On further investigation, this behavior is specific to my config. It has something to do with nw.js picking up my chromium policies. When I disable chromium policies, the issue goes away.

I would still like to see my other suggested changes, since I think they are an improvement.

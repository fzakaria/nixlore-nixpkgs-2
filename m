From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.warpinator: fix updateScript
Date: Thu, 08 Sep 2022 06:50:21 +0000
Message-ID: <190264.c1240297678@nixpkgs.nixlore.dev>
In-Reply-To: <190264@nixpkgs.nixlore.dev>
References: <190264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190264#issuecomment-1240297678
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`master.mint21` can be retagged to another commit by CI. We can't use the update script provided by `buildPythonApplication` for this case.

Marking this PR as draft to prevent the bot from opening the same PR again.

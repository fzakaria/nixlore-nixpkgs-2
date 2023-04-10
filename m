From: "stepech" <stepech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: Update IDEs
Date: Mon, 10 Apr 2023 16:13:37 +0000
Message-ID: <224528.c1502014127@nixpkgs.nixlore.dev>
In-Reply-To: <224528@nixpkgs.nixlore.dev>
References: <224528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224528#issuecomment-1502014127
X-GitHub-Login: stepech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I thought. The update script seems to correctly notice when there is a new update, but it force pushes without applying it. (Like jetbrains Gateway, which is already on 2023.1, but you still have old one in the PR)

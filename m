From: "replicant1197" <replicant1197@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix plugin path discovery for Qt 6
Date: Fri, 09 Jun 2023 10:22:21 +0000
Message-ID: <236770.c1584342865@nixpkgs.nixlore.dev>
In-Reply-To: <236770@nixpkgs.nixlore.dev>
References: <236770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236770#issuecomment-1584342865
X-GitHub-Login: replicant1197
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao thank you for your input. I've spent some time to understand the NixOS side of the plumbing given what you said and I understand how it works now. I disagree with some aspects of the current implementation but that is the reality of technical debt. Also, it is outside of the scope of this PR.

The issue at this point, indeed, lies in Home Manager and I'll return to forming a PR for Home Manager instead.

I'll close this PR now. Thank you again.

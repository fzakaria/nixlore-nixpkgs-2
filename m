From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] [22.05] Prepare for backporting Chromium M105
Date: Fri, 02 Sep 2022 22:41:42 +0000
Message-ID: <189520.c1235950421@nixpkgs.nixlore.dev>
In-Reply-To: <189520@nixpkgs.nixlore.dev>
References: <189520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189520#issuecomment-1235950421
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly amended the last commit to force a new commit hash as CI seemed to confuse this PR with the accidental one (I guess it tries to lookup the PR via the GitHub API based on the commit hash or something like that - I didn't look into it though):
https://github.com/NixOS/nixpkgs/runs/8164891591?check_suite_focus=true
https://github.com/NixOS/nixpkgs/runs/8164891493?check_suite_focus=true
https://github.com/NixOS/nixpkgs/runs/8164891456?check_suite_focus=true
https://github.com/NixOS/nixpkgs/runs/8164891498?check_suite_focus=true

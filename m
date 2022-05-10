From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.38.1 -> 0.40.0
Date: Tue, 10 May 2022 18:17:48 +0000
Message-ID: <172359.c1122719883@nixpkgs.nixlore.dev>
In-Reply-To: <172359@nixpkgs.nixlore.dev>
References: <172359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172359#issuecomment-1122719883
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting too many open files issues on darwin now

*edit:* fixed with `ulimit -n 1024`

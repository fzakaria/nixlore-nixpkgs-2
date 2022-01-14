From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable BPF_UNPRIV_DEFAULT_OFF on 5.10 and later
Date: Fri, 14 Jan 2022 17:44:19 +0000
Message-ID: <154994.r853193246@nixpkgs.nixlore.dev>
In-Reply-To: <154994@nixpkgs.nixlore.dev>
References: <154994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154994#pullrequestreview-853193246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I trust the kernel team more so than myself.

I say we should merge it. Only really advanced users, which use BPF will notice. ( I guess downstream tools will probably be the most affected.)

Maybe add a release note?

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

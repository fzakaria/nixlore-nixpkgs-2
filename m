From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] lz4: patch CVE-2021-3520 and null pointer dereference
Date: Mon, 31 May 2021 11:53:44 +0000
Message-ID: <124976.c851437855@nixpkgs.nixlore.dev>
In-Reply-To: <124976@nixpkgs.nixlore.dev>
References: <124976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124976#issuecomment-851437855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked Graham to allow for a staging-next like workflow, similar to what we have on unstable. Had issues last release around queuing large rebuild PRs. We probably should have named the jobset to reflect this.... But we didn't.

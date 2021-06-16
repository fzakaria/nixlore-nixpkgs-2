From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: drop enca dependency, not supported anymore
Date: Wed, 16 Jun 2021 06:29:49 +0000
Message-ID: <123915.c862085516@nixpkgs.nixlore.dev>
In-Reply-To: <123915@nixpkgs.nixlore.dev>
References: <123915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123915#issuecomment-862085516
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The split2flac package doesn't seem to be maintained (upstream), but it was added to nixpkgs after maintenance was stopped. At least it's still a (optional) dependency for the latest version.

@jfrankenau are you still using split2flac?

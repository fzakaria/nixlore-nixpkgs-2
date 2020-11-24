From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wine update
Date: Tue, 24 Nov 2020 12:26:10 +0000
Message-ID: <104719.c732942362@nixpkgs.nixlore.dev>
In-Reply-To: <104719@nixpkgs.nixlore.dev>
References: <104719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104719#issuecomment-732942362
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik Ok, let's do that then.

A note on `cert-path.patch`: I tried to do a nixpkgs-review on the current state of the PR and the patch no longer applies correctly to the stable wine version, so we'll need two variants of that one for the time being I think.

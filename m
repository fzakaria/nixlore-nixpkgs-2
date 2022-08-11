From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Manual update dnsproxy to 0.43.1
Date: Thu, 11 Aug 2022 15:50:17 +0000
Message-ID: <186044.c1212173329@nixpkgs.nixlore.dev>
In-Reply-To: <186044@nixpkgs.nixlore.dev>
References: <186044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186044#issuecomment-1212173329
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, too many people pinged already, still wrong base branch targeted, should be release-22.05. Please open a new PR and address the feedback provided by @zakame. Also we clearly need to cherry-pick the commit that already landed on master, not create something new.

Please read through CONTRIBUTING.md as well, it tells you how to do a proper rebase without notifying most everyone CODEOWNER out there.

From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRaspberryPi4: backport fix for C0 revisions
Date: Tue, 05 Oct 2021 01:13:12 +0000
Message-ID: <139865.c933979021@nixpkgs.nixlore.dev>
In-Reply-To: <139865@nixpkgs.nixlore.dev>
References: <139865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139865#issuecomment-933979021
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... that's why I was hoping to get the 2021.10 release quickly enough: I wanted to check for potential issues with the patch before merging, and it looks like it doesn't apply cleanly *as-it-is* on 2021.10.

I'll port the patch.

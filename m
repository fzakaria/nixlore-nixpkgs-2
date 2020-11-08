From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmwareLinuxNonfree: 2020-09-18 -> 2020-10-22
Date: Sun, 08 Nov 2020 21:45:14 +0000
Message-ID: <103028.c723670365@nixpkgs.nixlore.dev>
In-Reply-To: <103028@nixpkgs.nixlore.dev>
References: <103028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103028#issuecomment-723670365
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package just provides firmware that is loaded when specific hardware is available; I would write a test, but am unsure how it would work without access to all of that hardware.

This package is updated monthly upstream and since it is required to be updated for new hardware to work and can include security mitigations I would like to ask if it is okay for me to @NeQuissimus message you each month after I prepare the pull request to get it merged in a timely manner unless there is someone else that would be better to contact.

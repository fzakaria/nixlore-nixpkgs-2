From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shepherd: init at 1.14.1
Date: Sat, 28 Aug 2021 06:51:52 +0000
Message-ID: <135833.c907583225@nixpkgs.nixlore.dev>
In-Reply-To: <135833@nixpkgs.nixlore.dev>
References: <135833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135833#issuecomment-907583225
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I followed the tutorial [here](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/doc/languages-frameworks/javascript.section.md#javascript-packages-inside-nixpkgs-javascript-packages-nixpkgs), but there's quite a large diff, so let me know if I didn't do something correctly.

Yeah, I don't agree with instruction when it suggests to put generated files in the PR. This approach tends to create merge conflicts and unreadable diffs.

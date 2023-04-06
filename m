From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snobol4: init at 2.3.1
Date: Thu, 06 Apr 2023 20:28:26 +0000
Message-ID: <225028.c1499585042@nixpkgs.nixlore.dev>
In-Reply-To: <225028@nixpkgs.nixlore.dev>
References: <225028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225028#issuecomment-1499585042
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build:

Any decipherable errors? I suppose I should have been stricter with the sandbox. The Makefile tries too hard to find things in `/usr` sometimes.

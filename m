From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.pt2-clone and others hang
Date: Thu, 04 Nov 2021 19:00:21 +0000
Message-ID: <144613.c961332142@nixpkgs.nixlore.dev>
In-Reply-To: <144613@nixpkgs.nixlore.dev>
References: <144613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144613#issuecomment-961332142
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out tests still hang sometimes so my fix didn't really fix the root issue. We can probably just revert it and live with the pain of hanging tests

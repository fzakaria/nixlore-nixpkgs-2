From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix build on Darwin, fix test timeout
Date: Mon, 20 Feb 2023 19:46:39 +0000
Message-ID: <217000.c1437483003@nixpkgs.nixlore.dev>
In-Reply-To: <217000@nixpkgs.nixlore.dev>
References: <217000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217000#issuecomment-1437483003
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You've mentioned darwin tests, but I don't think the current integration test for keepassxc has darwin support. It's using the x11.

You're right, I misread the PR description. Thanks a lot, it seems the tests are now fixed! :tada:

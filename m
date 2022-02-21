From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 14.7.0 -> 14.8.0
Date: Mon, 21 Feb 2022 21:47:32 +0000
Message-ID: <161225.c1047249891@nixpkgs.nixlore.dev>
In-Reply-To: <161225@nixpkgs.nixlore.dev>
References: <161225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161225#issuecomment-1047249891
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max-wittig See the commit I added on how to set the variable for tests. Unfortunatly I didn't figure out how to get all tests to pass as some expect to run in a git repo. For now I disabled the tests to get the build running, but I would like to have them enabled before merging.

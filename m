From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_himalaya:_0.5.5_=E2=86=92_0.5.8?=
Date: Mon, 07 Mar 2022 14:00:11 +0000
Message-ID: <162465.c1060717286@nixpkgs.nixlore.dev>
In-Reply-To: <162465@nixpkgs.nixlore.dev>
References: <162465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162465#issuecomment-1060717286
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught something a second too late: It would be nice if the reasoning for the `--lib` was documented in a comment. You don't necessarily need to change that now, but it's something to keep in mind for the next time. It's always good to document these things. In this case it may be useful for future contributors that may want to enable integration tests.

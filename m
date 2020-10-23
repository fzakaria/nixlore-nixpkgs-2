From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: fix calculation of max line length
Date: Fri, 23 Oct 2020 15:58:44 +0000
Message-ID: <101472.c715429607@nixpkgs.nixlore.dev>
In-Reply-To: <101472@nixpkgs.nixlore.dev>
References: <101472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101472#issuecomment-715429607
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rationale: I chose to use a patch so that when this file changes in the future we are more likely to get a build error than runtime error.

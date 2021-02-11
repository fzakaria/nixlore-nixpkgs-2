From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.2.2 -> 2021.2.3
Date: Thu, 11 Feb 2021 16:29:59 +0000
Message-ID: <112772.c777621197@nixpkgs.nixlore.dev>
In-Reply-To: <112772@nixpkgs.nixlore.dev>
References: <112772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112772#issuecomment-777621197
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try and see if you can reproduce this with fewer xdist jobs, like -n 2 (GHA runners have two cpu threads)?

With `-n 2` the tests are passing for me.

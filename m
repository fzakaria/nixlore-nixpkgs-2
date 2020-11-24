From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 13.6.0 -> 13.6.1
Date: Tue, 24 Nov 2020 21:13:10 +0000
Message-ID: <104689.c733236594@nixpkgs.nixlore.dev>
In-Reply-To: <104689@nixpkgs.nixlore.dev>
References: <104689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104689#issuecomment-733236594
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the hint. I had to set buildFlags instead of GOFLAGS, but it did fix the issue.

From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: fix dylib on darwin
Date: Mon, 25 Jan 2021 10:07:02 +0000
Message-ID: <110740.c766703359@nixpkgs.nixlore.dev>
In-Reply-To: <110740@nixpkgs.nixlore.dev>
References: <110740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110740#issuecomment-766703359
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the first time I tried this nixUnstable was still failing, but I tried to build again and it passed. I'm not sure if a test is flaky, or if it depends on sandbox behavior, or something else.

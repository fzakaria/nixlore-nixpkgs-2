From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srvc: fix build on darwin, set meta.mainProgram
Date: Thu, 10 Nov 2022 22:56:24 +0000
Message-ID: <200574.c1311002545@nixpkgs.nixlore.dev>
In-Reply-To: <200574@nixpkgs.nixlore.dev>
References: <200574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200574#issuecomment-1311002545
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increasing the timeout values should be able to fix this if it is high enough. I'm not familiar with srvc, is there any reason there has to be a timeout?

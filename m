From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llama: init at 1.0.1
Date: Wed, 15 Dec 2021 15:15:19 +0000
Message-ID: <150472.c994889792@nixpkgs.nixlore.dev>
In-Reply-To: <150472@nixpkgs.nixlore.dev>
References: <150472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150472#issuecomment-994889792
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In it's current form this does not build `go: inconsistent vendoring in /build/source:`.

Upstream just released a new update, it also fixes the build failure, I've written a patch here: http://0x0.st/-F7-.txt

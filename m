From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: add debug info
Date: Tue, 24 Jan 2023 06:42:15 +0000
Message-ID: <212256.c1401460018@nixpkgs.nixlore.dev>
In-Reply-To: <212256@nixpkgs.nixlore.dev>
References: <212256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212256#issuecomment-1401460018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why `separateDebugInfo=true` isn't the default? (it has no effect on platforms which don't support it -- i.e. non-Linux-GCC).

LGTM, but the fact that I don't already know the answer to the above question means I'm probably not qualified to approve this sort of thing.

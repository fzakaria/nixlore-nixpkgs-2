From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: allow timer to be disabled
Date: Sun, 21 May 2023 16:30:20 +0000
Message-ID: <163897.c1556219834@nixpkgs.nixlore.dev>
In-Reply-To: <163897@nixpkgs.nixlore.dev>
References: <163897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163897#issuecomment-1556219834
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you not achieve the  same effect by setting `timerConfig` to an empty attrset?

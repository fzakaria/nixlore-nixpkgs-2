From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: manual-config: use a non-random path for $buildRoot
Date: Thu, 18 May 2023 15:24:09 +0000
Message-ID: <232508.c1553228119@nixpkgs.nixlore.dev>
In-Reply-To: <232508@nixpkgs.nixlore.dev>
References: <232508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232508#issuecomment-1553228119
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct: this patch, when applied, makes the build reproducible. See the linked bug for the current status and a screenshot of the current repro issue with the build IDs.

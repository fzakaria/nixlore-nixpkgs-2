From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Elisp cleanups
Date: Thu, 16 Sep 2021 23:16:37 +0000
Message-ID: <137944.c921326005@nixpkgs.nixlore.dev>
In-Reply-To: <137944@nixpkgs.nixlore.dev>
References: <137944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137944#issuecomment-921326005
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the tarball job. a3c0347b944342995677f46b6c5dc0c02c21e3ac contains invalid syntax.

Fix in #138199

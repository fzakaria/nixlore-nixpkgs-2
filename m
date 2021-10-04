From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: disable flaky test
Date: Mon, 04 Oct 2021 10:38:24 +0000
Message-ID: <138236.c933358315@nixpkgs.nixlore.dev>
In-Reply-To: <138236@nixpkgs.nixlore.dev>
References: <138236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138236#issuecomment-933358315
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for finding the that. I can just remove the skip on this test in the next release.
I'll try to backport if I can find somebody running on 21.05.

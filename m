From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: assert isLinux to avoid eval error on darwin
Date: Wed, 03 Mar 2021 13:33:52 +0000
Message-ID: <114974.r602895792@nixpkgs.nixlore.dev>
In-Reply-To: <114974@nixpkgs.nixlore.dev>
References: <114974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114974#pullrequestreview-602895792
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Isn't it enough to check for supported platforms for your querying?

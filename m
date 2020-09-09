From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: fix build on darwin
Date: Wed, 09 Sep 2020 14:02:48 +0000
Message-ID: <97525.r485042256@nixpkgs.nixlore.dev>
In-Reply-To: <97525@nixpkgs.nixlore.dev>
References: <97525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97525#pullrequestreview-485042256
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built this on NixOS with clangStdenv. It did indeed fail before, and this commit fixes that. LGTM.

Reviewed-by: Synthetica9 <Synthetica9@users.noreply.github.com>

From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.21.2 -> 0.23.1
Date: Wed, 10 Jan 2024 16:59:42 +0000
Message-ID: <231839.c1885241122@nixpkgs.nixlore.dev>
In-Reply-To: <231839@nixpkgs.nixlore.dev>
References: <231839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231839#issuecomment-1885241122
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong. The `fetchAttrs.sha256` hid that it was, in fact, broken before.

From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.3.1 -> 3.8.0
Date: Mon, 13 Jul 2020 19:54:03 +0000
Message-ID: <92691.c657758862@nixpkgs.nixlore.dev>
In-Reply-To: <92691@nixpkgs.nixlore.dev>
References: <92691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92691#issuecomment-657758862
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, kustomize is part of kubectl, but it doesn't get any updates. On latest kubectl, kustomize is still on version 2. As long as nothing changes, it makes sense to me to keep a separate package

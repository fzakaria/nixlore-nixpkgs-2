From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] .github/workflows/editorconfig.yml: remove
Date: Tue, 08 Sep 2020 20:22:02 +0000
Message-ID: <97428.c689114802@nixpkgs.nixlore.dev>
In-Reply-To: <97428@nixpkgs.nixlore.dev>
References: <97428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97428#issuecomment-689114802
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since the normal backport process is to merge into master, shouldn't almost all cherry picks from master already be compliant to this? The only exception would be release-only affecting PRs, and even then I think having this isn't detrimental.

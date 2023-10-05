From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MacOS compatible mktemp in cc-wrapper
Date: Thu, 05 Oct 2023 08:36:41 +0000
Message-ID: <258608.r1659223416@nixpkgs.nixlore.dev>
In-Reply-To: <258608@nixpkgs.nixlore.dev>
References: <258608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258608#pullrequestreview-1659223416
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Was able to reproduce the issue in Bazel / rules_nixpkgs on macOS and this does fix it.

Reviewed-by: malt3 <malt3@users.noreply.github.com>

From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: wrap all time-dependent commands with faketime
Date: Mon, 24 Apr 2023 22:07:06 +0000
Message-ID: <227873.r1398868813@nixpkgs.nixlore.dev>
In-Reply-To: <227873@nixpkgs.nixlore.dev>
References: <227873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227873#pullrequestreview-1398868813
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Successfully
 - tested basic functionality of ConTeXt with the fixed uuids
 - ran the testsuite on x86_64-linux
 - built texlive.combined.scheme-full twice on the same machine and got identical results.

Reviewed-by: apfelkuchen6 <apfelkuchen6@users.noreply.github.com>

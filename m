From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cross compilation fixes
Date: Sat, 15 Apr 2023 12:12:19 +0000
Message-ID: <225977.r1386444699@nixpkgs.nixlore.dev>
In-Reply-To: <225977@nixpkgs.nixlore.dev>
References: <225977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225977#pullrequestreview-1386444699
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes seem sane and work for me for x86_64-linux -> aarch64-linux cross (rebuild count is >3k though so I did not check dependents aside from #225664)

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>

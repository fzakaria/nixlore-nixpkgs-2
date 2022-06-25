From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.4.0 -> 2.4.2
Date: Sat, 25 Jun 2022 05:30:45 +0000
Message-ID: <178921.r1019269630@nixpkgs.nixlore.dev>
In-Reply-To: <178921@nixpkgs.nixlore.dev>
References: <178921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178921#pullrequestreview-1019269630
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM and for now not needed to change `kubectlVersion` as it's the same for this release https://github.com/argoproj/argo-cd/blob/master/go.mod#L91.

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>

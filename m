From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Relax syscall filter after go upgrade; add acme to tested set
Date: Mon, 24 Oct 2022 13:48:11 +0000
Message-ID: <197544.r1153174840@nixpkgs.nixlore.dev>
In-Reply-To: <197544@nixpkgs.nixlore.dev>
References: <197544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197544#pullrequestreview-1153174840
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just hit into this issue as well, LGTM, this PR solves the lego/minica SIGSYS crash problem.

Reviewed-by: delroth <delroth@users.noreply.github.com>

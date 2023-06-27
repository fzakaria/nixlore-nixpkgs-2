From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-graph: init at unstable-2023-01-01
Date: Tue, 27 Jun 2023 21:29:29 +0000
Message-ID: <239751.rc1244381773@nixpkgs.nixlore.dev>
In-Reply-To: <239751.patch.f36d2759a716@nixpkgs.nixlore.dev>
References: <239751@nixpkgs.nixlore.dev> <239751.patch.f36d2759a716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239751#discussion_r1244381773
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Minor nit, but since you need to rebase anyway:
Could you improve the scope of `maintainer: update matrix`?
E.g. `maintainers: update cafkafk' matrix`

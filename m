From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Sat, 06 May 2023 16:49:52 +0000
Message-ID: <230196.c1537180153@nixpkgs.nixlore.dev>
In-Reply-To: <230196@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#issuecomment-1537180153
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a small refactor happening in https://github.com/NixOS/nixpkgs/pull/226088 so maybe we merge that and you could rebase the PR?
I struggle a bit with the mixing of jq and bash since it's making the code a bit harder to follow for me

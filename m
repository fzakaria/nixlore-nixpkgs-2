From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: avoid building under /tmp on darwin
Date: Fri, 14 Apr 2023 11:55:53 +0000
Message-ID: <226033.r1385317703@nixpkgs.nixlore.dev>
In-Reply-To: <226033@nixpkgs.nixlore.dev>
References: <226033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226033#pullrequestreview-1385317703
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, I'd like to integrate this directly into https://github.com/NixOS/nixpkgs/pull/224469 to avoid adding the version constraints, also waiting for https://github.com/NixOS/nixpkgs/pull/226018 as it may fix a wide range of problems we are currently having with qt6 packaging.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>

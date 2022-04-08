From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rr: fix 'list-git-tags' call
Date: Fri, 08 Apr 2022 13:59:59 +0000
Message-ID: <167603.r936484632@nixpkgs.nixlore.dev>
In-Reply-To: <167603@nixpkgs.nixlore.dev>
References: <167603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167603#pullrequestreview-936484632
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving since the issue of not updating the version seems to be because of a change in format that upstream tags its releases, so the update to 0.2.0 will have to be done manually (and them it should work automatically).

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>

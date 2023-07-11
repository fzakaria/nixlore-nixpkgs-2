From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Tue, 11 Jul 2023 07:25:31 +0000
Message-ID: <242681.r1523555082@nixpkgs.nixlore.dev>
In-Reply-To: <242681@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#pullrequestreview-1523555082
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please make also sure, that before merging you squash everything together into exactly 2 commits:

1. add yourself as maintainer, message: "maintainers: Add sund3RRR as a maintainer"
2. everything related to the package: "collision: init at 3.5.0"

You also might want to add a `meta.mainProgram`.

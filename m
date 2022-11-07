From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Mon, 07 Nov 2022 22:17:37 +0000
Message-ID: <198963.r1171172002@nixpkgs.nixlore.dev>
In-Reply-To: <198963@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#pullrequestreview-1171172002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails with ``make: /usr/bin/env: No such file or directory`` which means the program env tries to launch does not exist.

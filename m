From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fennel-language-server: init at 2022-10-26
Date: Mon, 16 Feb 2026 00:43:45 +0000
Message-ID: <209173.c3905833883@nixpkgs.nixlore.dev>
In-Reply-To: <209173@nixpkgs.nixlore.dev>
References: <209173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209173#issuecomment-3905833883
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request behaves deeply anomalously: the repository is deleted, which normally force‐closes a pull request, and yet it has been reopened somehow anyway. The mergeability check seems to spin endlessly and CI is not running, so there is no way to merge it. (FWIW, it would not pass CI due to e.g. the enforcement of tree‐wide formatting since this PR was opened.)

As this PR cannot be merged, it should probably be closed.

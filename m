From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Tue, 27 Jun 2023 19:43:40 +0000
Message-ID: <187032.c1610114654@nixpkgs.nixlore.dev>
In-Reply-To: <187032@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#issuecomment-1610114654
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time darwin succeeded while x86_64-linux instead failed, on the same package: scikit-image. Likely that package is flaky.
It's pretty safe to assume the problem is not introduced in this PR.

How do i rebase to staging?

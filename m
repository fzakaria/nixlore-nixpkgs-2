From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.bitstring: 4.0.2 -> 4.1.2
Date: Tue, 10 Oct 2023 09:37:53 +0000
Message-ID: <260163.r1667059472@nixpkgs.nixlore.dev>
In-Reply-To: <260163@nixpkgs.nixlore.dev>
References: <260163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260163#pullrequestreview-1667059472
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

(I'm not thrilled about commits that indicate single-line meta changes but actually consist of multiple changes in the package file. I find that more difficult to review. Please use `pkg: reformat` or `pkg: refactor` commits as needed. Also, this PR seem to be more about nitrokey-app2 than bitstring, but the PR doesn't say anything about that.)

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>

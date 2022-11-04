From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duply: fix ftp usage
Date: Fri, 04 Nov 2022 14:19:35 +0000
Message-ID: <199525.r1168611603@nixpkgs.nixlore.dev>
In-Reply-To: <199525@nixpkgs.nixlore.dev>
References: <199525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199525#pullrequestreview-1168611603
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

duplicity has a ton of backends, so I guess providing all of them up front (and keeping `--set PATH`) is difficult. LGTM.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>

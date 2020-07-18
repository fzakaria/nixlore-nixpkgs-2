From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-nondeterminism: fix build on darwin
Date: Sat, 18 Jul 2020 16:08:50 +0000
Message-ID: <93427.r451066478@nixpkgs.nixlore.dev>
In-Reply-To: <93427@nixpkgs.nixlore.dev>
References: <93427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93427#pullrequestreview-451066478
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me. I didn't know the shebang had a size limit. I just found out a related issue #35353 and a similar fix #66446 (adding for posterity).

Reviewed-by: zaninime <zaninime@users.noreply.github.com>

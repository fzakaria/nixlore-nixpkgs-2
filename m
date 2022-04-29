From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Fri, 29 Apr 2022 23:27:29 +0000
Message-ID: <163588.c1113859607@nixpkgs.nixlore.dev>
In-Reply-To: <163588@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#issuecomment-1113859607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``git rebase --onto=$(git merge-base upstream/master upstream/staging) HEAD~4``

Make sure to replace upstream with the right remote name.

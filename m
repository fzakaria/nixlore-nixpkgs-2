From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: use hash instead of sha256
Date: Mon, 15 Aug 2022 20:28:58 +0000
Message-ID: <186842.c1215757521@nixpkgs.nixlore.dev>
In-Reply-To: <186842@nixpkgs.nixlore.dev>
References: <186842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186842#issuecomment-1215757521
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Django uses hash since the 3.2.15 upgrade, so this change is warranted.

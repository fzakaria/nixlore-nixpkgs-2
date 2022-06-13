From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: use patched git version from gitaly
Date: Mon, 13 Jun 2022 17:33:42 +0000
Message-ID: <174393.c1154195211@nixpkgs.nixlore.dev>
In-Reply-To: <174393@nixpkgs.nixlore.dev>
References: <174393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174393#issuecomment-1154195211
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git source itself is not contained in the gitaly repo, so the right git version has to be fetched somehow.

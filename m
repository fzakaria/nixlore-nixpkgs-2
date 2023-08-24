From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Thu, 24 Aug 2023 11:42:19 +0000
Message-ID: <241692.c1691519852@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1691519852
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need a rebase after #246577 landed a couple of day ago?

It shouldn’t. This PR doesn’t touch any of the files that were modified in that PR, and staging should have the changes from #246577 already merged into it anyway.

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change file type associations in KDE
Date: Sat, 02 Oct 2021 20:53:18 +0000
Message-ID: <108240.c932818954@nixpkgs.nixlore.dev>
In-Reply-To: <108240@nixpkgs.nixlore.dev>
References: <108240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108240#issuecomment-932818954
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a workaround, manually removing the ksycoca cache with `rm ~/.cache/ksycoca5_*` after changing file type associations fixes the problem for me.

Does running `kbuildsycoca5` also fix the issue?

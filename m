From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Thu, 22 Oct 2020 09:00:00 +0000
Message-ID: <101186.c714344507@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-714344507
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build wasn't as bad as I feared, it finished!  :) 

Unfortunately, https://github.com/NixOS/nixpkgs/commit/e991a1ea1f28b26b41cc5ad596ddbfc3750d5427 wasn't the cause of the issue.

Unless anyone has ideas for targeted commits for me to revert, I'll try bisecting later today, when I have time.

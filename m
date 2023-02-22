From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sphinx-5.3.0 on master
Date: Wed, 22 Feb 2023 09:50:45 +0000
Message-ID: <217647.c1439722127@nixpkgs.nixlore.dev>
In-Reply-To: <217647@nixpkgs.nixlore.dev>
References: <217647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217647#issuecomment-1439722127
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, on master this is not reproducible, it seems to be due to the changes in this PR: https://github.com/NixOS/nixpkgs/pull/217637

Thank you for looking into this, could you please try build sphinx again in that branch?

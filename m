From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ssh) authentication fails for root with empty password on netboot image
Date: Sun, 18 Apr 2021 14:15:49 +0000
Message-ID: <119710.c821998461@nixpkgs.nixlore.dev>
In-Reply-To: <119710@nixpkgs.nixlore.dev>
References: <119710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119710#issuecomment-821998461
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to work even if `UsePAM no` is prepended to the sshd configuration.

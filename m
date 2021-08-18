From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox can't launch any VMs
Date: Wed, 18 Aug 2021 14:26:18 +0000
Message-ID: <133341.c901160954@nixpkgs.nixlore.dev>
In-Reply-To: <133341@nixpkgs.nixlore.dev>
References: <133341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133341#issuecomment-901160954
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this is the same issue as #123851. The only workaround I've found so far is disabling audio completely for the VM.

Yes, duplicate of #123851. Only solution that works for me is disabling audio.

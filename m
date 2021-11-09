From: "alexdewar" <alexdewar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 5.15 is not building
Date: Tue, 09 Nov 2021 10:03:12 +0000
Message-ID: <144894.c963995204@nixpkgs.nixlore.dev>
In-Reply-To: <144894@nixpkgs.nixlore.dev>
References: <144894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144894#issuecomment-963995204
X-GitHub-Login: alexdewar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the shoddy bug report. @andersk you're right that it's not actually the kernel package that's at fault here. In my case it's actually ``linuxPackages_latest.rtl88x2bu`` that's at fault.

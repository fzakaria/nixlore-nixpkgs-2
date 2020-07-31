From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.anbox fails to build (kallsyms_lookup_name)
Date: Fri, 31 Jul 2020 14:46:29 +0000
Message-ID: <91367.c667157459@nixpkgs.nixlore.dev>
In-Reply-To: <91367@nixpkgs.nixlore.dev>
References: <91367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91367#issuecomment-667157459
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any downsides to enabling these?

If not, we could just enable them in the regular kernel by default. The modules have been upstreamed.

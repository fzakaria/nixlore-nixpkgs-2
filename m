From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microcodeIntel update makes ASUS UX305CA unbootable
Date: Wed, 09 Dec 2020 14:36:13 +0000
Message-ID: <105172.c741812177@nixpkgs.nixlore.dev>
In-Reply-To: <105172@nixpkgs.nixlore.dev>
References: <105172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105172#issuecomment-741812177
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just sad. I wonder whether we should revert to 20200616 then.

Can you check for open issues over at
https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/issues?

On Wed, Dec 09, 2020 at 01:31:21AM -0800, Alexei Robyn wrote:
> Oh, *this* is why my laptop won't boot... `20201118` does not fix it, I am able to boot fine with `20200616`.
> 
> -- 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/105172#issuecomment-741650093

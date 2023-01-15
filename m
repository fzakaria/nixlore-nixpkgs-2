From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils-0.188: fails to compile against latest curl (7.87.0)
Date: Sun, 15 Jan 2023 18:43:12 +0000
Message-ID: <210911.c1383222299@nixpkgs.nixlore.dev>
In-Reply-To: <210911@nixpkgs.nixlore.dev>
References: <210911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210911#issuecomment-1383222299
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can use this patch https://sourceware.org/git/?p=elfutils.git;a=commit;h=6560fb26a62ef135a804357ef4f15a47de3e49b3

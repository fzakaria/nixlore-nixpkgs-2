From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia_17-bin` build failure on x86_64-linux as of `350731a8`
Date: Wed, 16 Mar 2022 08:38:02 +0000
Message-ID: <164380.c1068868692@nixpkgs.nixlore.dev>
In-Reply-To: <164380@nixpkgs.nixlore.dev>
References: <164380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164380#issuecomment-1068868692
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed 16 Mar 2022, Samuel Ainsworth wrote:
> 
> Looking at the logs, I'm not seeing any failures, yet the job has failed twice now and it's not hitting the 6 hour timeout.

Looks like a bot failure to me. The referenced commit is unrelated to Julia and builds/tests working fine for me locally on NixOS and the referenced commit.

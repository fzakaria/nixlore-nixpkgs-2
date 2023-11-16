From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Thu, 16 Nov 2023 21:39:29 +0000
Message-ID: <255923.c1815356429@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-1815356429
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > With this workaround, how do you install other kernels such as the wolfram or octave ones? For the wolfram one we currently have `wolfram-notebook`.
> 
> It looks up for kernels in .local/share/jupyter

I mean in NixOS, e.g., using the kernel derivation used by `wolfram-notebook`.

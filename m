From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC42 tracking issue
Date: Thu, 04 Nov 2021 23:36:05 +0000
Message-ID: <144575.c961510603@nixpkgs.nixlore.dev>
In-Reply-To: <144575@nixpkgs.nixlore.dev>
References: <144575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144575#issuecomment-961510603
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think some of the modules in the list are false positives, some already implement structural settings but provide `extraConfig` as a fallback or use `extraConfig` from another module. The list is a helpful reference nonetheless.

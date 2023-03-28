From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Vmware Workstation
Date: Tue, 28 Mar 2023 02:50:12 +0000
Message-ID: <223476.c1486127960@nixpkgs.nixlore.dev>
In-Reply-To: <223476@nixpkgs.nixlore.dev>
References: <223476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223476#issuecomment-1486127960
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `libxcrypt-legacy` from https://github.com/NixOS/nixpkgs/commit/9b766dd41b9b49cb0c1b1f3317fc2273f1f8f3a0 solves the issue. Putting PR soon.

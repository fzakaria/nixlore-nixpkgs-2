From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Thu, 01 Jun 2023 00:34:12 +0000
Message-ID: <221035.c1571141892@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1571141892
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the release of NixOS 23.05 earlier today, the Nvidia drivers should now rebuild again on stable for everyone. I think this issue can be closed, as there should no longer be any need for workarounds. Personally, I'm now successfully running again on kernel 6.3.5 and Nvidia driver 530.41.03.

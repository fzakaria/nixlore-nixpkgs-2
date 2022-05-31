From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware segmentation fault
Date: Tue, 31 May 2022 09:17:05 +0000
Message-ID: <175570.c1141883756@nixpkgs.nixlore.dev>
In-Reply-To: <175570@nixpkgs.nixlore.dev>
References: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570#issuecomment-1141883756
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good point: `lddtree` is confused. I'll debug it separately.

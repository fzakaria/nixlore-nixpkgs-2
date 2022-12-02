From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Vaapi video decode not working on nvidia beta drivers 525.53 works on 520 stable
Date: Fri, 02 Dec 2022 21:11:46 +0000
Message-ID: <203705.c1335849056@nixpkgs.nixlore.dev>
In-Reply-To: <203705@nixpkgs.nixlore.dev>
References: <203705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203705#issuecomment-1335849056
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#204104 makes it so the vaapi driver will at least not crash, but it will simply report that there are no decoders available.

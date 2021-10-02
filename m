From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Sat, 02 Oct 2021 10:10:22 +0000
Message-ID: <125156.c932726904@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#issuecomment-932726904
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this out on the pinephone (tested kclock, krecorder and kalk).
![IMG_20211002_120413](https://user-images.githubusercontent.com/9799623/135711772-5605d5c3-4b38-4726-a8b3-b10b247df06e.jpg)

Apart from krecorder missing some icons for the buttons (I had to click on them blindly), they do build on aarch64. Krecorder somehow doesn't show recordings that I save, but it's _probably_ not related to packaging.

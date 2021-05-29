From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sat, 29 May 2021 20:06:05 +0000
Message-ID: <119856.c850891468@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-850891468
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the (admittedly thick to navigate) [pricing list](https://www.oracle.com/cloud/price-list.html#compute-vm), coupled with the [free tied page](https://www.oracle.com/ca-en/cloud/free/#always-free), I'm led to believe there is up to 10GB available free for custom images.

Expect an edit to this message, I'm chatting with a live agent about this.

**Update**: Custom Images, or sometimes called BYOI (bring your own image) is **NOT** part of the free tier. The account needs to be a paid account for this to work.

Note that during the trial you can upload custom images. It is unclear what happens after the fact, but with the agen't responses I believe they count towards the 10GB available for block storage, but you're simply unable to upload new images.

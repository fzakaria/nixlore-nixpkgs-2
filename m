From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Sun, 14 Nov 2021 19:52:54 +0000
Message-ID: <121513.r805508767@nixpkgs.nixlore.dev>
In-Reply-To: <121513@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#pullrequestreview-805508767
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @SuperSandro2000 ! Most of your comments are due to the fact that I kept the old Xen 4.10 around along with the new 4.15.

I'd like to remove the old 4.10 of course, but I don't know fully where/how it is used. Do you think it's safe to do?

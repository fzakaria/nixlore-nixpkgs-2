From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantik: 1.2.5 -> 1.2.7
Date: Sun, 12 Sep 2021 14:22:43 +0000
Message-ID: <135982.r752164951@nixpkgs.nixlore.dev>
In-Reply-To: <135982@nixpkgs.nixlore.dev>
References: <135982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135982#pullrequestreview-752164951
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Semantik 1.2.7

* Fix the rendering of activity elements start/end
* Fix the installation on Arch
* Fix saving empty documents
* Improve the layout for various diagram elements (usecase/component/decision)

Semantik 1.2.6

* Hide top-right corner data flags on empty map items `#103`

---

Builds and runs, I am not sure how to use this, mostly fine I think (tested opening [the sample file](https://gitlab.com/ita1024/semantik/-/blob/master/example.sem), and creating some elements, saving files, all looks good so far).

https://user-images.githubusercontent.com/20080233/132991272-8e7e1f1d-cf59-4f1d-863f-74049b62cefc.png

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>

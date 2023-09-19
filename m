From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Tue, 19 Sep 2023 13:41:31 +0000
Message-ID: <256115.c1725596735@nixpkgs.nixlore.dev>
In-Reply-To: <256115@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#issuecomment-1725596735
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I had to touch your `nanoflann` package since `alice-vision` requires an older version to compile. You might want to review whether you are fine with the changes.

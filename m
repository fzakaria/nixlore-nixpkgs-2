From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eris-go: init at 20230114
Date: Sun, 15 Jan 2023 20:21:44 +0000
Message-ID: <210271.r1249340623@nixpkgs.nixlore.dev>
In-Reply-To: <210271@nixpkgs.nixlore.dev>
References: <210271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210271#pullrequestreview-1249340623
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not sure if we'd be better off setting `subPackages = [ "eris-get" "eris-server" ]`, it works as expected but also runs no tests...

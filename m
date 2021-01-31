From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-ozone: init at 3.22a
Date: Sun, 31 Jan 2021 17:29:03 +0000
Message-ID: <108868.c770417913@nixpkgs.nixlore.dev>
In-Reply-To: <108868@nixpkgs.nixlore.dev>
References: <108868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108868#issuecomment-770417913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how can we make it pass?

libudev is an alias which ofborg ignores. I think udev should be the right package.

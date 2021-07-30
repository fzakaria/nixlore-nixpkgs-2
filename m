From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix flaky test and run tests as group
Date: Fri, 30 Jul 2021 16:24:50 +0000
Message-ID: <132087.c890003443@nixpkgs.nixlore.dev>
In-Reply-To: <132087@nixpkgs.nixlore.dev>
References: <132087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132087#issuecomment-890003443
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see if orborg can now run all the tests without having to list them:

@ofborg test kubernetes

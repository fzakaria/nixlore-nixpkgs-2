From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,git}: don't try to patch non-existing _LIBCPP_USE_AVAILABILITY_APPLE
Date: Sun, 30 Jan 2022 01:45:50 +0000
Message-ID: <155462.c1025047349@nixpkgs.nixlore.dev>
In-Reply-To: <155462@nixpkgs.nixlore.dev>
References: <155462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155462#issuecomment-1025047349
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, might be good to get a darwin user to comment or test but hard to argue with 1)current code does nothing and 2)the linked change seems to make this unnecessary (as mentioned/expected).

Thanks for submitting this!

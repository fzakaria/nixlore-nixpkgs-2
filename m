From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: fix configure.am error with --enable-sensors
Date: Thu, 31 Aug 2023 21:50:41 +0000
Message-ID: <252637.r1605824234@nixpkgs.nixlore.dev>
In-Reply-To: <252637@nixpkgs.nixlore.dev>
References: <252637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252637#pullrequestreview-1605824234
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Probably only works because configure is checking if libsensors is available.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>

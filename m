From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: disable some potentially failing s3fs tests
Date: Sun, 07 Nov 2021 03:38:30 +0000
Message-ID: <144800.c962546827@nixpkgs.nixlore.dev>
In-Reply-To: <144800@nixpkgs.nixlore.dev>
References: <144800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144800#issuecomment-962546827
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl Unfortunately we can't remove the `minio` dependency. Without it, `arrow-s3fs-test` will fail to start at all.

Thank you for checking!

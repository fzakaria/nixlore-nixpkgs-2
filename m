From: "kelszo" <kelszo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth low energy devices stopped working on newer linux kernels (6.4)
Date: Fri, 28 Jul 2023 23:46:30 +0000
Message-ID: <242313.c1656469943@nixpkgs.nixlore.dev>
In-Reply-To: <242313@nixpkgs.nixlore.dev>
References: <242313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242313#issuecomment-1656469943
X-GitHub-Login: kelszo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely related to https://bugzilla.kernel.org/show_bug.cgi?id=217651

Seems to be a patch in the pipeline so let's hope it is related so we can return to the latest kernel version :)

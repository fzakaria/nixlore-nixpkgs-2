From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: 8.16.1 -> 8.17.0
Date: Mon, 27 Mar 2023 08:35:20 +0000
Message-ID: <223346.c1484732709@nixpkgs.nixlore.dev>
In-Reply-To: <223346@nixpkgs.nixlore.dev>
References: <223346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223346#issuecomment-1484732709
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I will refrain from updating coqPackages. Patching compcert was not enough, we need a new release that is compatible with 8.17 (currently some warnings are being treated as errors).

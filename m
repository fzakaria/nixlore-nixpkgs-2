From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] step-ca: 0.15.15 -> 0.16.0
Date: Wed, 28 Jul 2021 14:41:18 +0000
Message-ID: <131821.c888366986@nixpkgs.nixlore.dev>
In-Reply-To: <131821@nixpkgs.nixlore.dev>
References: <131821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131821#issuecomment-888366986
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dguibert Sorry but I realized that this package is not reproducible and tried to fix it. This should really not break it as the buildid is just a value in an elf section but feel free to quickly check again.

From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Qtile
Date: Thu, 23 Jul 2020 04:51:25 +0000
Message-ID: <93617.c662817282@nixpkgs.nixlore.dev>
In-Reply-To: <93617@nixpkgs.nixlore.dev>
References: <93617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93617#issuecomment-662817282
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools_scm needs to be added and https://github.com/NixOS/nixpkgs/issues/93688 .

postPatch needs to have the paths updated, that seems to be it.

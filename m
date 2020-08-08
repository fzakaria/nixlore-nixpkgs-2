From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.protobuf: Use default version of protobuf
Date: Sat, 08 Aug 2020 06:05:38 +0000
Message-ID: <94920.c670830084@nixpkgs.nixlore.dev>
In-Reply-To: <94920@nixpkgs.nixlore.dev>
References: <94920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94920#issuecomment-670830084
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should leave a comment stating that "if a protobuf upgrade causes many Python packages to fail, please pin it here to the previous version".

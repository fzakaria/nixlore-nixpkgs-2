From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2loopback: Fix issue with buildEnv using bin output
Date: Fri, 20 Aug 2021 07:44:21 +0000
Message-ID: <134818.c902501997@nixpkgs.nixlore.dev>
In-Reply-To: <134818@nixpkgs.nixlore.dev>
References: <134818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134818#issuecomment-902501997
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'd think it makes that `buildEnv` empty and you get no modules.

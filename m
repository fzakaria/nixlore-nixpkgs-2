From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf hook: propagate patchelf failure
Date: Fri, 12 May 2023 12:48:10 +0000
Message-ID: <231465.c1545692999@nixpkgs.nixlore.dev>
In-Reply-To: <231465@nixpkgs.nixlore.dev>
References: <231465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231465#issuecomment-1545692999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is guarded by `isELF` just two lines above.  EDIT: maybe I misunderstood what you really meant.

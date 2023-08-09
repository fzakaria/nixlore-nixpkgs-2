From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: use correct variable to set meta.mainProgram
Date: Wed, 09 Aug 2023 09:36:00 +0000
Message-ID: <247955.c1670995100@nixpkgs.nixlore.dev>
In-Reply-To: <247955@nixpkgs.nixlore.dev>
References: <247955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247955#issuecomment-1670995100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

true but if we have the variable we might as well use it to not have any edge cases in the future where that might not be correct.

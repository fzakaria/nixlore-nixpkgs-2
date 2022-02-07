From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Mon, 07 Feb 2022 04:44:35 +0000
Message-ID: <102613.c1031069705@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-1031069705
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's already implemented for the most part. The major thing is to make it so that people stop using propagatedBuildInputs by default.

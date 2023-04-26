From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_amazon-ssm-agent_3.0.755.0_=E2=86=92_3.2.81?= =?utf-8?q?5.0?=
Date: Wed, 26 Apr 2023 00:50:40 +0000
Message-ID: <226907.c1522604457@nixpkgs.nixlore.dev>
In-Reply-To: <226907@nixpkgs.nixlore.dev>
References: <226907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226907#issuecomment-1522604457
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that we applied the patch for [CVE-2022-29527](https://github.com/advisories/GHSA-87pw-p9qx-p46w) in #204876, the security issue should be mitigated.
> 
> An upgrade would be nice, I do not remember why but it was not trivial.

I think it is due to the patches applied against the package. I was looking at trying to upgrade it in #226960.

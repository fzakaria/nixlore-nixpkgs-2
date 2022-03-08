From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafdrop: init at 3.29.0
Date: Tue, 08 Mar 2022 18:23:05 +0000
Message-ID: <162742.r903412520@nixpkgs.nixlore.dev>
In-Reply-To: <162742@nixpkgs.nixlore.dev>
References: <162742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162742#pullrequestreview-903412520
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[The last commit message is not appropriate](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes). Since `kafdrop` is just being introduced here, there should only be one commit, not another with a version upgrade. So quash the commits with commit message `kafrop: init at 3.29.0` and change the pr title accordingly.

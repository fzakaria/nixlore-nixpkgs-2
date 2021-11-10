From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.62.0 -> 1.62.1
Date: Wed, 10 Nov 2021 14:17:27 +0000
Message-ID: <145290.r802649824@nixpkgs.nixlore.dev>
In-Reply-To: <145290@nixpkgs.nixlore.dev>
References: <145290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145290#pullrequestreview-802649824
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`vscode` and `vscode-fhs` basic functionality looks good on x86_64 NixOS.

For `vscode-fhs` there is recently opened #145354 and I cannot reproduce the issue with the combination of pantheon + chromium + vscode-fhs and the issue should not block this from merging.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>

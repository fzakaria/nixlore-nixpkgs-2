From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All labels should have descriptions
Date: Mon, 13 Nov 2023 08:12:57 +0000
Message-ID: <197227.c1807645539@nixpkgs.nixlore.dev>
In-Reply-To: <197227@nixpkgs.nixlore.dev>
References: <197227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197227#issuecomment-1807645539
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the moment struggling to workout if `12.approvals: 1` is anyone has commented saying the approve/tested the PR or if it's a maintainer that approves. A description to the label would help clarify.

"12.approvals: x" is based on hitting the approve button in Github's UI. If a maintainer approves, it will also add the "12.approved-by: package-mantainer" label. See #264633. I definitely agree that it should be documented.

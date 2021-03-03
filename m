From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium client ID policy change
Date: Wed, 03 Mar 2021 13:42:41 +0000
Message-ID: <104067.c789722612@nixpkgs.nixlore.dev>
In-Reply-To: <104067@nixpkgs.nixlore.dev>
References: <104067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104067#issuecomment-789722612
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For #110245 we need to remove `google_default_client_{id,secret}` anyway so I'll close this in favor of that issue (IIRC Google's mail / blog post for this issue was't very specific but it's likely related(/identical) to #110245).

From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 1.21.0 -> 1.22.0
Date: Thu, 29 Jul 2021 00:37:14 +0000
Message-ID: <131906.r717569744@nixpkgs.nixlore.dev>
In-Reply-To: <131906@nixpkgs.nixlore.dev>
References: <131906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131906#pullrequestreview-717569744
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please remove `go-bindata`, it isn't needed now that upstream is using `go:embed`.

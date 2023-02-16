From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden.webvault: build from source
Date: Thu, 16 Feb 2023 22:39:35 +0000
Message-ID: <216583.c1433822991@nixpkgs.nixlore.dev>
In-Reply-To: <216583@nixpkgs.nixlore.dev>
References: <216583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216583#issuecomment-1433822991
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the webvault bump because

> Be aware that the latest vaultwarden release is not always forward-compatible with the latest web-vault version, so you might want to [use an older version](https://github.com/dani-garcia/bw_web_builds/releases) of vaultwarden-web to ensure compatibility.

https://github.com/dani-garcia/vaultwarden/wiki/Third-party-packages#unofficial-packaging-status

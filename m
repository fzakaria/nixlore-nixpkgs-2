From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 2.09 -> 2.10
Date: Mon, 16 Nov 2020 09:49:38 +0000
Message-ID: <103921.r531162058@nixpkgs.nixlore.dev>
In-Reply-To: <103921@nixpkgs.nixlore.dev>
References: <103921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103921#pullrequestreview-531162058
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> 0 of 0 passed binary check by having a zero exit code.
>
> 0 of 0 passed binary check by having the new version present in output.

`weed version` returns a 0 exit code and its output contains the version number - is it possible to configure nixpkgs-update to pick that up or would that require changes?

Reviewed-by: raboof <raboof@users.noreply.github.com>

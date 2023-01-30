From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-ffi: init at 0.9.2 and make possible to build Apache mod_tls with it
Date: Mon, 30 Jan 2023 01:36:20 +0000
Message-ID: <213168.r1274379993@nixpkgs.nixlore.dev>
In-Reply-To: <213168@nixpkgs.nixlore.dev>
References: <213168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213168#pullrequestreview-1274379993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the security framework dependency is only required for Apache or should be propagated in rusttls. Otherwise lgtm

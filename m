From: "pr0ton11" <pr0ton11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 07 Feb 2023 09:21:00 +0000
Message-ID: <207552.c1420448569@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1420448569
X-GitHub-Login: pr0ton11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I remove the featuremask?

`"amdgpu.ppfeaturemask=0xffd3fff"  # Specific for the AMD Radeon RX 7900 XTX`

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvino with UHD Graphics 600 error "GPU program build failed!"
Date: Mon, 29 Jan 2024 14:39:25 +0000
Message-ID: <245597.c1914828362@nixpkgs.nixlore.dev>
In-Reply-To: <245597@nixpkgs.nixlore.dev>
References: <245597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245597#issuecomment-1914828362
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't be surprised if this was a limitation on GPU inference on that model.

Even though Intel claims to support basically everying from a 6th gen CPU. https://www.intel.com/content/www/us/en/developer/tools/openvino-toolkit/system-requirements.html#tab-blade-1-1

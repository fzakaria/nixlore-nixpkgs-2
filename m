From: "mchack-work" <mchack-work@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tillitis-{gateware,firmware,qemu}: init at 23.03.1
Date: Wed, 26 Apr 2023 14:04:57 +0000
Message-ID: <227404.c1523481145@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404#issuecomment-1523481145
X-GitHub-Login: mchack-work
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You won't be able to try the FPGA bitstream (what you call gateware) on an ordinary TKey bought from the Tillitis shop. It has already been provisioned with a bitstream inside the FPGA's own configuration memory and locked down.

Please ping me at mc at tillitis.se and I'll see what I can do.

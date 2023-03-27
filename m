From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: default to 23.0.1
Date: Mon, 27 Mar 2023 12:23:35 +0000
Message-ID: <223238.c1485045252@nixpkgs.nixlore.dev>
In-Reply-To: <223238@nixpkgs.nixlore.dev>
References: <223238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223238#issuecomment-1485045252
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automatic `rm` line would be easier to maintain than a patch, as we'll now need to support multiple versions simultaneously.  But not a big deal.

From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update ROCm to 3.9.0
Date: Thu, 05 Nov 2020 03:46:28 +0000
Message-ID: <102602.c722123530@nixpkgs.nixlore.dev>
In-Reply-To: <102602@nixpkgs.nixlore.dev>
References: <102602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102602#issuecomment-722123530
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to go!

The patch applied cleanly to the overlay, but `hip` took a bit of work to update. I'm not seeing any issues yet with `rocm-smi`, but I will report back if anything comes up.

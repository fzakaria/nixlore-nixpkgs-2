From: "jarkkojs" <jarkkojs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_enarx: init at 5.19-rc5-enarx-5
Date: Mon, 11 Jul 2022 12:32:04 +0000
Message-ID: <181081.c1180352779@nixpkgs.nixlore.dev>
In-Reply-To: <181081@nixpkgs.nixlore.dev>
References: <181081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181081#issuecomment-1180352779
X-GitHub-Login: jarkkojs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. 5.19 will include SNP and TDX **guest** side patches. 5.20-rc1 will include SGX2 patches. SNP and TDX **host** side patches are currently going through review process (hopefully getting in b4 v5.21 merge window).

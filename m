From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm-opencl-icd: init at 3.5.0
Date: Wed, 15 Jul 2020 16:50:40 +0000
Message-ID: <92914.c658877863@nixpkgs.nixlore.dev>
In-Reply-To: <92914@nixpkgs.nixlore.dev>
References: <92914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92914#issuecomment-658877863
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the note @danieldk, I compiled two small OpenCL examples from the [ROCm docs](https://rocmdocs.amd.com/en/latest/Programming_Guides/Opencl-programming-guide.html#example) and it worked great (once I set `OCL_ICD_VENDORS=results/rocm-opencl-icd/etc/OpenCL/vendors/`, the trailing slash is important).

Thanks for testing!

> I guess I’m a little bit more than a user ;)

Whoops, didn't notice that you are involved in GPUOpen. :astonished: :smiley:

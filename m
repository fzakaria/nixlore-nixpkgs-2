From: "DolphinChips" <DolphinChips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL programs segfault when used in combination with AMD GPUs
Date: Mon, 04 Apr 2022 04:58:45 +0000
Message-ID: <166315.c1087116177@nixpkgs.nixlore.dev>
In-Reply-To: <166315@nixpkgs.nixlore.dev>
References: <166315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166315#issuecomment-1087116177
X-GitHub-Login: DolphinChips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing in https://github.com/RadeonOpenCompute/ROCm-docker, I found https://github.com/RadeonOpenCompute/ROCR-Runtime/issues/133, which contains solution for my problem. Closing this issue

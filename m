From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable RANDOM_TRUST_CPU
Date: Mon, 08 Mar 2021 16:50:29 +0000
Message-ID: <114208.c792894535@nixpkgs.nixlore.dev>
In-Reply-To: <114208@nixpkgs.nixlore.dev>
References: <114208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114208#issuecomment-792894535
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I had to limit this to >= 4.19 kernels in ecce29eba2206e4fc8db91c61d5e6272583ece9e
This option does not exist for older kernels

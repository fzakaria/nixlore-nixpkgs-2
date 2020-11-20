From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Fri, 20 Nov 2020 09:55:12 +0000
Message-ID: <95808.c731067818@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-731067818
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if this is a naive suggestion, but could this be resolved by statically linking everything (e.g. glibc) in the drivers themselves?

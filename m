From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNginxConfig: use crossplane to test the output
Date: Fri, 03 Mar 2023 00:53:07 +0000
Message-ID: <219247.c1452780502@nixpkgs.nixlore.dev>
In-Reply-To: <219247@nixpkgs.nixlore.dev>
References: <219247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219247#issuecomment-1452780502
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nixosTests.nginx nixosTests.nginx-auth nixosTests.nginx-etag nixosTests.nginx-globalredirect nixosTests.nginx-http3 nixosTests.nginx-modsecurity nixosTests.nginx-njs nixosTests.nginx-pubhtml nixosTests.nginx-sandbox nixosTests.nginx-sso nixosTests.nginx-variants

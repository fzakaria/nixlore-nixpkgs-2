From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.46 -> 2.4.47
Date: Fri, 30 Apr 2021 04:24:48 +0000
Message-ID: <121233.c829795104@nixpkgs.nixlore.dev>
In-Reply-To: <121233@nixpkgs.nixlore.dev>
References: <121233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121233#issuecomment-829795104
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121233` at fe563d71 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- hhvm
- libsForQt512.kcachegrind
- php73Extensions.pcs
- php73Extensions.v8
- php73Extensions.v8js
- php73Extensions.zmq
- php73Packages.phpmd
- php74Extensions.pcs
- php74Extensions.pthreads
- php74Extensions.v8
- ...

  345 packages skipped due to time constraints:

- adminer
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- mod_ca (apacheHttpdPackages.mod_ca)
- mod_crl (apacheHttpdPackages.mod_crl)
- mod_csr (apacheHttpdPackages.mod_csr)
- mod_dnssd (apacheHttpdPackages.mod_dnssd)
- mod_fastcgi (apacheHttpdPackages.mod_fastcgi)
- mod_ocsp (apacheHttpdPackages.mod_ocsp)
- mod_pkcs12 (apacheHttpdPackages.mod_pkcs12)
- mod_python (apacheHttpdPackages.mod_python)
- ...

  2 packages built successfully:

- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)

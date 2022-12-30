From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpir, gf2x: fix cross compilation
Date: Fri, 30 Dec 2022 07:03:55 +0000
Message-ID: <208319.c1367759455@nixpkgs.nixlore.dev>
In-Reply-To: <208319@nixpkgs.nixlore.dev>
References: <208319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208319#issuecomment-1367759455
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 208319` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.qiskit-terra

  40 packages built:

- arb
- eclib
- flint
- gf2x
- gfan
- giac
- giac-with-xcas
- gnss-sdr
- gnuradio
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.grnet
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.rds
- gnuradio3_9
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradio3_9Packages.gnuradio
- gnuradio3_9Packages.grnet
- gnuradioPackages.gnuradio
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- kmymoney
- latte-integrale
- libsForQt5.alkimia (plasma5Packages.alkimia)
- mpir
- ntl
- polymake
- pynac
- python310Packages.symengine
- python39Packages.symengine
- qradiolink
- sage
- sageWithDoc
- singular
- symengine

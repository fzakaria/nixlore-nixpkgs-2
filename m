From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.numpyro: add missing input for tests
Date: Sun, 14 May 2023 12:39:38 +0000
Message-ID: <231808.c1546891006@nixpkgs.nixlore.dev>
In-Reply-To: <231808@nixpkgs.nixlore.dev>
References: <231808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231808#issuecomment-1546891006
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231808` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  48 packages failed to build:

- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.h5netcdf
- python310Packages.h5netcdf.dist
- python310Packages.jaxopt
- python310Packages.jaxopt.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-aer.dist
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ibmq-provider.dist
- python310Packages.qiskit-ignis
- python310Packages.qiskit-ignis.dist
- python310Packages.qiskit-nature
- python310Packages.qiskit-nature.dist
- python310Packages.qiskit-optimization
- python310Packages.qiskit-optimization.dist
- python310Packages.qiskit.dist
- python310Packages.sunpy
- python310Packages.sunpy.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.h5netcdf
- python311Packages.h5netcdf.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.qiskit-aer
- python311Packages.qiskit-aer.dist
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ibmq-provider.dist
- python311Packages.qiskit-ignis
- python311Packages.qiskit-ignis.dist
- python311Packages.qiskit-nature
- python311Packages.qiskit-nature.dist
- python311Packages.qiskit-optimization
- python311Packages.qiskit-optimization.dist
- python311Packages.sunpy
- python311Packages.sunpy.dist

  10 packages built:

- python310Packages.cvxpy
- python310Packages.cvxpy.dist
- python310Packages.numpyro
- python310Packages.numpyro.dist
- python310Packages.qutip
- python310Packages.qutip.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.qutip
- python311Packages.qutip.dist

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.qiskit: 0.20.0 -> 0.23.1, update dependencies & subpackages
Date: Tue, 01 Dec 2020 06:55:18 +0000
Message-ID: <100007.r541532268@nixpkgs.nixlore.dev>
In-Reply-To: <100007@nixpkgs.nixlore.dev>
References: <100007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100007#pullrequestreview-541532268
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/100007
3 packages marked as broken and skipped:
python27Packages.docplex python37Packages.qasm2image python38Packages.qasm2image

31 packages built:
google-music-scripts home-assistant python27Packages.pylatexenc python37Packages.docplex python37Packages.fastjsonschema python37Packages.google-music python37Packages.httpcore python37Packages.httpx python37Packages.pproxy python37Packages.pylatexenc python37Packages.qiskit python37Packages.qiskit-aer python37Packages.qiskit-aqua python37Packages.qiskit-ibmq-provider python37Packages.qiskit-ignis python37Packages.qiskit-terra python37Packages.retworkx python38Packages.docplex python38Packages.fastjsonschema python38Packages.google-music python38Packages.httpcore python38Packages.httpx python38Packages.pproxy python38Packages.pylatexenc python38Packages.qiskit python38Packages.qiskit-aer python38Packages.qiskit-aqua python38Packages.qiskit-ibmq-provider python38Packages.qiskit-ignis python38Packages.qiskit-terra python38Packages.retworkx
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

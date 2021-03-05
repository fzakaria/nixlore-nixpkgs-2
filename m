From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxpy: 1.1.10 -> 1.1.11
Date: Fri, 05 Mar 2021 20:51:35 +0000
Message-ID: <115210.c791680878@nixpkgs.nixlore.dev>
In-Reply-To: <115210@nixpkgs.nixlore.dev>
References: <115210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115210#issuecomment-791680878
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115210` at 0074b7b7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- python37Packages.cvxpy <https://gist.github.com/cab074dd875cf7716d77227a2d49f48e>
- python37Packages.qiskit <https://gist.github.com/8371c564ad2f14b356286aea7036dd59>
- python37Packages.qiskit-aer <https://gist.github.com/064a03076aeb4a4fd887e0d580c103cd>
- python37Packages.qiskit-aqua <https://gist.github.com/f04cee4c596dd1bdf8d969d1954dab03>
- python37Packages.qiskit-ignis <https://gist.github.com/7c65d766793e0f0f409763abec949b8d>
- python38Packages.cvxpy <https://gist.github.com/5b18b9c2b0dbc9ed967d44e4466be700>
- python38Packages.qiskit <https://gist.github.com/d2c526ec17b3d7303b8d962cef84eb30>
- python38Packages.qiskit-aer <https://gist.github.com/96332c732e555e07e75880dba82a1b35>
- python38Packages.qiskit-aqua <https://gist.github.com/4f01b86284171d9896e9764821852c4c>
- python38Packages.qiskit-ignis <https://gist.github.com/01806b442c26f0a794df69a3dd1070c0>
- python39Packages.cvxpy <https://gist.github.com/af1e9e719d76848b7bb88d0c731e4257>
- python39Packages.qiskit <https://gist.github.com/4decef7bf385416cecaa1e5f52efe3fa>
- python39Packages.qiskit-aer <https://gist.github.com/a827d99cf9f49cfeb38f250e294d8363>
- python39Packages.qiskit-aqua <https://gist.github.com/0f67886b372dcfbed2d5cd37d0d770e3>
- python39Packages.qiskit-ignis <https://gist.github.com/db7af43d10016720b4dfe67b0b66cf4b>

--------

Result of `nixpkgs-review pr 115210` at 0074b7b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.qiskit <https://gist.github.com/046fc9a00e23013a3d36df405fae7cce>

  14 packages built:

- python37Packages.cvxpy <https://gist.github.com/0a31c81835afca312e9e5b68e3afc412>
- python37Packages.qiskit <https://gist.github.com/f9ce17cf06dd3cee981a2b112ef95d99>
- python37Packages.qiskit-aer <https://gist.github.com/ef89bf7bb1a0b469b46cfcfb6a135ea9>
- python37Packages.qiskit-aqua <https://gist.github.com/4fca1771b53020c207268a091162af16>
- python37Packages.qiskit-ignis <https://gist.github.com/ed86d8d6207d4875d83c0fee0dbd080c>
- python38Packages.cvxpy <https://gist.github.com/0cc728642d1dd7ea759d55307b065a77>
- python38Packages.qiskit <https://gist.github.com/d203af33e6e03ba3565f6f50c18492b7>
- python38Packages.qiskit-aer <https://gist.github.com/7dfe88e05f4af8303f4e3f194f8403c3>
- python38Packages.qiskit-aqua <https://gist.github.com/e8f345590a19aa594c9bf8e832ed4c6b>
- python38Packages.qiskit-ignis <https://gist.github.com/be4798b6c7cb88490c483cd31ca446c9>
- python39Packages.cvxpy <https://gist.github.com/f02edbe4e1432ec8f4160b3bb23f34b7>
- python39Packages.qiskit-aer <https://gist.github.com/15820f4064643cf06fc2619e38b22542>
- python39Packages.qiskit-aqua <https://gist.github.com/48423d928aef23ed3992914538d7f762>
- python39Packages.qiskit-ignis <https://gist.github.com/7a47916cc4dfb4d6b577c73d48094a21>

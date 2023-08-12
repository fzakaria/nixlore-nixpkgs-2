From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Sat, 12 Aug 2023 13:45:38 +0000
Message-ID: <248581.c1675923411@nixpkgs.nixlore.dev>
In-Reply-To: <248581@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1675923411
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/barxxd0wbrpw9b18hbi9b7mizivx61iy-bugsalot-336a705.drv' failed with exit code 1;
       last 9 log lines:
       > exporting https://github.com/crioux/bugsalot.git (rev 336a7053faadf990b9362edf5752ef34fa1f9615) into /nix/store/4viihzaanlzcq8b1ywdpr07dan5g2qsr-bugsalot-336a705
       > Initialized empty Git repository in /nix/store/4viihzaanlzcq8b1ywdpr07dan5g2qsr-bugsalot-336a705/.git/
       > error: cannot run ssh: No such file or directory
       > fatal: unable to fork
       > error: cannot run ssh: No such file or directory
       > fatal: unable to fork
       > error: cannot run ssh: No such file or directory
       > fatal: unable to fork
       > Unable to checkout 336a7053faadf990b9362edf5752ef34fa1f9615 from https://github.com/crioux/bugsalot.git.
       For full logs, run 'nix log /nix/store/barxxd0wbrpw9b18hbi9b7mizivx61iy-bugsalot-336a705.drv'.

```

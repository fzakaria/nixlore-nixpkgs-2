From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Fri, 05 May 2023 09:11:58 +0000
Message-ID: <230061.c1535964504@nixpkgs.nixlore.dev>
In-Reply-To: <230061@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#issuecomment-1535964504
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @IndeedNotJames while editing locally, I made sure that there is no extra lines at the end of default.nix file but in the GitHub UI, it's visible. 
I got this error message from the [workflow](https://github.com/NixOS/nixpkgs/actions/runs/4891618409/jobs/8732357252?pr=230061). 
```bash
pkgs/applications/networking/cluster/k8sgpt/default.nix:
	Wrong line endings or new final newline
```
Can you please guide me here if there's something I'm missing w.r.t tabs or spaces possibly? 
I will wait for the review before I rebase.

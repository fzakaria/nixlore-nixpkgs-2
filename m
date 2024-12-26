From: "devinrsmith" <devinrsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: kvm2 plugin fails due to shared library issue
Date: Thu, 26 Dec 2024 23:39:06 +0000
Message-ID: <115878.c2563171900@nixpkgs.nixlore.dev>
In-Reply-To: <115878@nixpkgs.nixlore.dev>
References: <115878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115878#issuecomment-2563171900
X-GitHub-Login: devinrsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minikube does not seem to pick up `pkgs.docker-machine-kvm2`; I'm not sure if it needs to be built or configured differently?

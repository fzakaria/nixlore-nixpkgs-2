From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiled git uses wrong bash
Date: Sat, 02 Jan 2021 10:22:03 +0000
Message-ID: <107639.c753456255@nixpkgs.nixlore.dev>
In-Reply-To: <107639@nixpkgs.nixlore.dev>
References: <107639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107639#issuecomment-753456255
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer there seems to be a lot more things pulling in native bash in a semi-minimal system:

![image](https://user-images.githubusercontent.com/183879/103455366-b5bd3180-4cec-11eb-8941-24ad5fd6baa1.png)

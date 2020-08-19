From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helm: fails to start with MESA errors
Date: Wed, 19 Aug 2020 16:14:02 +0000
Message-ID: <95806.c676521925@nixpkgs.nixlore.dev>
In-Reply-To: <95806@nixpkgs.nixlore.dev>
References: <95806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95806#issuecomment-676521925
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673402072 (and following comments) ;)
If you enable the verbose output (https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-667942575) you'll likely get something similar.
Also: Feel free to open a new issue if you find the source of this impurity (though this might be too time to find). Unfortunately we're getting a lot of those glibc impurities lately... :o

From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newcomputermodern: init at 4.4
Date: Tue, 28 Mar 2023 07:58:13 +0000
Message-ID: <223417.c1486389695@nixpkgs.nixlore.dev>
In-Reply-To: <223417@nixpkgs.nixlore.dev>
References: <223417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223417#issuecomment-1486389695
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol it would be fine to just repackage this from texlive, as per @apfelkuchen6 suggestion, you was too eager to delete the branch :)
This is slightly more convenient that it being a list, and would adhere to the output directory structure.
After all some other fonts are packaged two times too, like libertine that typst uses.

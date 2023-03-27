From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vscode-extensions: clean up
Date: Mon, 27 Mar 2023 19:53:51 +0000
Message-ID: <223434.c1485774255@nixpkgs.nixlore.dev>
In-Reply-To: <223434@nixpkgs.nixlore.dev>
References: <223434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223434#issuecomment-1485774255
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As upstream provides names in uppercase, these are correct:
> > 
> > * Arjun.swagger-viewer
> > * ms-vscode.PowerShell
> > * rioj7.commandOnAllFiles
> > * WakaTime.vscode-wakatime
> 
> In that case, these are inconsistent instead:
> 
>     * `angular.ng-template` -> `Angular.ng-template`
> 
>     * `antyos.openscad` -> `Antyos.openscad`
> 
>     * `azdavis.millet` -> `azdavis.Millet`
> 
>     * `b4dm4n.vscode-nixpkgs-fmt` -> `B4dM4n.nixpkgs-fmt` (the name is different from source as well)
> 
>     * `bbenoist.nix` -> `bbenoist.Nix`
> 
>     * `davidanson.vscode-markdownlint` -> `DavidAnson.vscode-markdownlint`
> 
>     * `divyanshuagrawal.competitive-programming-helper` -> `DivyanshuAgrawal.competitive-programming-helper`
> 
>     * `editorconfig.editorconfig` -> `EditorConfig.EditorConfig`
> 
>     * `elmtooling.elm-ls-vscode` -> `Elmtooling.elm-ls-vscode`
> 
>     * `golang.go` -> `golang.Go`
> 
>     * `graphql.vscode-graphql` -> `GraphQL.vscode-graphql`
> 
>     * `gruntfuggly.todo-tree` -> `Gruntfuggly.todo-tree`
> 
>     * `hookyqr.beautify` -> `HookyQR.beautify`
> 
>     * `ibm.output-colorizer` -> `IBM.output-colorizer`
> 
>     * `ionide.ionide-fsharp` -> `Ionide.Ionide-fsharp`
> 
>     * `james-yu.latex-workshop` -> `James-Yu.latex-workshop`
>       and so on

:-(

What should we do about this?

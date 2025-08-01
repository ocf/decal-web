{ stdenvNoCC, rubyPackages_3_2 }:

stdenvNoCC.mkDerivation {
  name = "decal-web";
  src = ./.;

  nativeBuildInputs = with rubyPackages_3_2; [
    jekyll
    github-pages
  ];

  buildPhase = ''
    jekyll build
  '';

  installPhase = ''
    mv _site $out
  '';
}

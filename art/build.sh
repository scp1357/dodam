#!/bin/bash
# 도담이 그림(kid.txt)으로 아이콘과 카톡 그림을 만들어 out 폴더에 담습니다
set -e
K=$(cat art/kid.txt)
S='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0'
mkdir -p out/icons
echo "$S 512 512\"><rect width=\"512\" height=\"512\" fill=\"#d3df6e\"/>$K</svg>" > icon.svg
echo "$S 512 512\"><rect width=\"512\" height=\"512\" fill=\"#d3df6e\"/><g transform=\"translate(67 67) scale(.74)\">$K</g></svg>" > mask.svg
D=; C=(4fb3d9 f28fa8 6ca838 f3a33b)
for i in $(seq 0 20); do D="$D<circle cx=\"$((40+i*56))\" cy=\"$((48-(i-10)*(i-10)*14/100))\" r=\"13\" fill=\"#${C[$((i%4))]}\"/>"; done
echo "$S 1200 600\"><rect width=\"1200\" height=\"600\" fill=\"#d3df6e\"/>$D<g font-family=\"Jua\" font-size=\"41\" fill=\"#26331f\"><text x=\"92\" y=\"180\" fill=\"#2f6a27\">강동, 함께 크는</text><text x=\"92\" y=\"320\" font-size=\"142\" letter-spacing=\"-3\">도담놀이터</text><text x=\"92\" y=\"421\">그림책 읽고 책 속 놀이 해 보는</text><text x=\"92\" y=\"477\">4~7세 아이들의 놀이터</text></g><g transform=\"translate(630 134) scale(.9766)\">$K</g></svg>" > kakao.svg
rsvg-convert -w 1200 kakao.svg -o out/kakao-1.png
for n in 180 192 512; do rsvg-convert -w $n icon.svg -o out/icons/icon-$n.png; done
rsvg-convert -w 512 mask.svg -o out/icons/icon-maskable-512.png
rsvg-convert -w 48 icon.svg -o out/favicon.png
cp index.html manifest.webmanifest out/

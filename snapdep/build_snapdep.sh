set -x

go version
pwd
ls -lh
cd onrender
# go mod tidy
# go mod download

git clone https://github.com/envsh/vcpkgbin.git
git clone --depth 1 -b deplib-static https://github.com/envsh/go-toxcore-c.git
rm -rfv go-toxcore-c/{lib,include} 1>&2
cp -va vcpkgbin/arm64-linux277/* go-toxcore-c/ 1>&2


echo "replace github.com/TokTok/go-toxcore-c => ./go-toxcore-c" >> go.mod

go build -o ../main123 1>&2

go build -o ./main123 1>&2

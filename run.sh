npm i --no-save --no-package-lock --prefix /tmp/pt prettier@3.8.1 >/dev/null
P="/tmp/pt/node_modules/.bin/prettier --no-config --prose-wrap preserve"
f=client-apps/web/README.md
$P $f | diff $f - > /tmp/new || true
git show HEAD~1:$f > /tmp/README.md; $P /tmp/README.md | diff /tmp/README.md - > /tmp/old || true
echo "new: $(grep -c '^[<>]' /tmp/new) old: $(grep -c '^[<>]' /tmp/old)"; grep AUDIENCE /tmp/new || echo "our line is clean"

#!/bin/bash

set -x

tag=$1
if [ -z "$1" ]; then
    echo "No tag is provided, NOT going to push to docker hub."
    tag="TEST"
fi


# COMMIT="master"
# COMMIT="512ee883e848d0aa0eeb02ec3acd2ec8fe7ae9f5"
# COMMIT="5716c270f441bb08b77009b838e08f7e67ad74bf"
# COMMIT="957e634483c5189b5f1907dee5c1df7dccfd8187"
# COMMIT="3c5c9642b77bd0dba67bee707464f0c716ef716a"
# COMMIT="bc58d18ba8e80b569b33021480fb26d9a4b9327a"
# COMMIT="193eac123a73881e5a6b7e05e6bda78f26070d89"
# COMMIT="da382923418a0dec3fdc1b33ed9385502069704f"
# COMMIT="31f6e7e1c386b072686a7011a2f036e3268c670c"
# COMMIT="486a587ff6b6e8abbf947f01acf2448aafd1c0b2"
# COMMIT="d8cf33040dfd1ca6ab32a25bed55316ba7168feb"
# COMMIT="cc0250fbedbfbe453b78a659ec11a91e02f07585"
# COMMIT="88b7cfcdbed7e73bf1e85d1ec30dc14ff59c0b68"
# COMMIT="568ccaea8298ae964f716f769b6dc07eb5b0d57a"
# COMMIT="9bdb4af834c217be07261f62d66110da88f85f3c"
# COMMIT="9a73cd8a3a1c279defb57ce047e135a52bff68cc"
# COMMIT="81591fff9b03b25036f018bbf1e23c024ffb629b"
# COMMIT="3bca65cc5e8a45c87979eb512be7663b4bf9c7c0"
# COMMIT="72774d7c32b08062a20681b00db7a24a231d80d1"
# COMMIT="7d98f90d34cbc202819a139d3957621bf56e963a"
# COMMIT="4a38fc4242d8340aa66ebfefc7e1413754c5f503"
# COMMIT="f904ea72f1d05f0fbc2158195674d394ea9433ef"
# COMMIT="f3dcd564306024b79f62207e74ca3ae25b7d16d9"
# COMMIT="fd9a1bb79e19ef6750062ab99109415d6d06ef3d"
# COMMIT="ab15aa833370cf3759ba8ee98245e09a86bb97fc"
# COMMIT="6646a4f0c42dc04d9b79433f7dde5481a02f95cf"
# COMMIT="9ae62fb06b2bae526328ab2f6931dc190996939c"
# COMMIT="77701aa9e468949a264191b16f144b324d44d49d"
# COMMIT="4016cdcada30be1e51faffd01c640f5abcf002e6"
# COMMIT="259d9f0975a55d12d330f2dd0cd8a7f088150474"
# COMMIT="ce43dcbfd625c8e06bdb797b85517b61933b32d0"
# COMMIT="65eeed7d380f6e1e0ca20c18bef618d4f2d35d90"
# COMMIT="e8379548aa0c668e8fe1d91b31cd9c3852398a78"
# COMMIT="909aa9515c84f882e10470ce0fdb890ff4fcf719"
# COMMIT="f8b94b75fc88c7b10bb2d3310867578074842b88"
# COMMIT="ddcffc10fe5878853b9bbb95b2f7643924780c74"
# COMMIT="5e0ef5f20dd0a22733c801950dd515e77d072889"
# COMMIT="7e414ecc938bf20b19758ff8c82d5706e7cf7a05"
# COMMIT="c768c87392a40fb89517b9456976e1e9d4055f39"
# COMMIT="ce214d74e492a3a874e7eed60ea280904cf6d8dc"
# COMMIT="a9fc93737da00134125ac8736a5b95724f4f8df3"
COMMIT="b6afe3cde08e5885cbcecc222b67d9175888a0ba"

wget https://github.com/glygen-glycan-data/PyGly/archive/${COMMIT}.zip -O PyGly.zip
unzip PyGly.zip
mv ./PyGly-$COMMIT/pygly ./pygly
mv ./PyGly-$COMMIT/scripts ./pygly-scripts
rm -rf PyGly-$COMMIT
rm PyGly.zip

cp ../../APIFramework.py ./APIFramework.py

docker build --build-arg CACHEBUSTER=`date +%s` -t glyomics/apiframework:$tag -t glyomics/apiframework:latest .
docker images glyomics/apiframework | head
if [ "$tag" != "TEST" ]; then
    docker push glyomics/apiframework:$tag
    docker push glyomics/apiframework:latest
fi

rm -rf pygly pygly-scripts
rm APIFramework.py




#!/bin/bash
set -eo pipefail

echo "[convert2bed] testing GFF attribute keys..."
input() {
    printf 'mock\ttest\tfeature\t2\t3\t.\t.\t.\t%s\n' \
        'gene_id=A;ccdsid=X' 'gene_id=B;ccdsis=Y' 'gene_id=C' \
        'gene_id=D;other_ccdsid=Z' 'ccdsid=Q;other_ccdsid=Z;gene_id=E'
}

input | convert2bed --input=gff --do-not-sort --attribute-key=ccdsid |
    cut -f4 | diff -u <(printf '%s\n' X . . . Q) -
input | convert2bed --input=gff --do-not-sort --attribute-key=gene_id |
    cut -f4 | diff -u <(printf '%s\n' A B C D E) -

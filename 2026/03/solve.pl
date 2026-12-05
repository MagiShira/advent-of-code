use strict;
use warnings;
use FindBin;

open my $fh, '<', "$FindBin::Bin/input" or die $!;
my @grid = map { chomp; [split //] } <$fh>;

my %tree;
my @trees;
for my $r (0 .. $#grid) {
    for my $c (0 .. $#{ $grid[$r] }) {
        next unless $grid[$r][$c] eq '#';
        $tree{"$r,$c"} = 1;
        push @trees, [$r, $c];
    }
}

my ($aligned, $any) = (0, 0);
for my $p (@trees) {
    my ($r, $c) = @$p;
    for my $q (@trees) {
        my ($dr, $dc) = ($q->[0] - $r, $q->[1] - $c);
        next unless $dr > 0 && $dc >= 0;
        next unless $tree{ ($r + $dc) . ',' . ($c - $dr) }
            && $tree{ ($r + $dr + $dc) . ',' . ($c + $dc - $dr) };
        $any++;
        $aligned++ if $dc == 0;
    }
}

print "P1: $aligned\n";
print "P2: $any\n";

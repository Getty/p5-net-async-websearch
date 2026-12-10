#!/usr/bin/env perl
use strict;
use warnings;
use Test::More;

# Every built-in provider endpoint is https; Net::Async::HTTP loads
# IO::Async::SSL lazily and does not depend on it itself.
open my $fh, '<', 'cpanfile' or plan skip_all => 'no cpanfile';
my $cpanfile = do { local $/; <$fh> };

for my $mod (qw( IO::Async::SSL HTTP::Request )) {
  like( $cpanfile, qr/^requires\s+'\Q$mod\E'/m, "cpanfile requires $mod" );
}

# IO::Async, IO::Async::SSL and Net::Async::HTTP all need perl 5.014, so that
# is the floor; parent is core from 5.10.1 and covered by it.
like( $cpanfile, qr/\Arequires\s+'perl',\s*'5\.014';/, 'cpanfile requires perl 5.014 first' );
unlike( $cpanfile, qr/^requires\s+'parent'/m, 'cpanfile does not list core parent' );

done_testing;

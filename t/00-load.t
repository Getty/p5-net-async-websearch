#!/usr/bin/env perl
use strict;
use warnings;
use File::Find ();
use Test::More;

# Every module under lib/ loads. @INC stays as the harness set it: Cwd on
# MSWin32 loads Win32.pm on its first call, so a loader that narrows @INC to
# lib/ while it searches dies before it has loaded anything.

my @modules;
File::Find::find(
  {
    no_chdir => 1,
    wanted   => sub {
      return unless /\.pm\z/;
      ( my $module = $File::Find::name ) =~ s{\Alib/}{};
      $module =~ s{\.pm\z}{};
      $module =~ s{/}{::}g;
      push @modules, $module;
    },
  },
  'lib',
);

ok scalar @modules, 'modules found under lib/';
require_ok $_ for sort @modules;

done_testing;

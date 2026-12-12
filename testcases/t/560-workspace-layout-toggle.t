#!perl
# vim:ts=4:sw=4:expandtab
#
# Please read the following documents before working on tests:
# • https://build.i3wm.org/docs/testsuite.html
#   (or docs/testsuite)
#
# • https://build.i3wm.org/docs/lib-i3test.html
#   (alternatively: perldoc ./testcases/lib/i3test.pm)
#
# • https://build.i3wm.org/docs/ipc.html
#   (or docs/ipc)
#
# • https://i3wm.org/downloads/modern_perl_a4.pdf
#   (unless you are already familiar with Perl)
#
# Verifies that 'layout toggle split' while the workspace is focused 
# reuses the existing split container instead of adding a new nesting 
# level on every toggle.

use i3test;

my $tmp = fresh_workspace;

open_window;
open_window;

cmd 'focus parent';    
is(focused_ws(), $tmp, 'focus is on the workspace');

cmd 'layout toggle split';
my ($nodes) = get_ws_content($tmp);
is(scalar @$nodes, 1, 'workspace has exactly one child after 1. toggle');
is($nodes->[0]->{layout}, 'splitv', 'layout is splitv');
is(scalar @{$nodes->[0]->{nodes}}, 2, 'both windows are inside it');

cmd 'layout toggle split';
($nodes) = get_ws_content($tmp);
is(scalar @$nodes, 1, 'exactly one child after the 2. toggle');
is($nodes->[0]->{layout}, 'splith', 'layout is splith');
is(scalar @{$nodes->[0]->{nodes}}, 2, 'no new nesting');

cmd 'layout toggle split';
($nodes) = get_ws_content($tmp);
is(scalar @$nodes, 1, 'exactly one child after the 3. toggle');
is($nodes->[0]->{layout}, 'splitv', 'layout is splitv');
is(scalar @{$nodes->[0]->{nodes}}, 2, 'no new nesting');

cmd 'layout toggle split';
($nodes) = get_ws_content($tmp);
is(scalar @$nodes, 1, 'exactly one child after 4. toggle');
is($nodes->[0]->{layout}, 'splith', 'layout is splith');
is(scalar @{$nodes->[0]->{nodes}}, 2, 'no new nesting');

done_testing;

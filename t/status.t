use v5.16;
use strict;
use warnings;
use FindBin;
use Test::More;

require "$FindBin::Bin/../examples/status.pl";
for my $pair ([message => 'MessageRef'], [send => 'SendRef'], [broadcast => 'BroadcastRef']) {
    my ($scope, $tag) = @$pair;
    my $xml = status_xml($scope, 'sample-1');
    like $xml, qr{<$tag>sample-1</$tag>\s*<Verbosity>results</Verbosity>}, $scope;
    unlike $xml, qr{Password|Username|SendFaxRequest}, 'no credentials or send operation';
}
for my $bad (['other', 'id'], ['message', ''], ['send', '<tag>'], ['broadcast', "a\n"]) {
    eval { status_xml(@$bad) };
    ok $@, 'reject unsupported scope or reference';
}
done_testing;

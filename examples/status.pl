use v5.16;
use strict;
use warnings;

# Only generate the application payload. A SOAP client supplies the envelope
# and WS-Security header when making an authenticated call.
sub status_xml {
    my ($scope, $ref) = @_;
    my %element = (message => 'MessageRef', send => 'SendRef', broadcast => 'BroadcastRef');
    die "Expected message, send or broadcast\n" unless defined $scope && exists $element{$scope};
    # A deliberately small alphabet for example references, not a service limit.
    die "Expected a reference using letters, digits, dots, underscores or hyphens\n"
        unless defined $ref && $ref =~ /\A[A-Za-z0-9._-]+\z/;
    my $tag = $element{$scope};
    return <<"XML";
<fax:FaxStatusRequest xmlns:fax="https://api.monopond.com/fax/soap/v2.1">
  <$tag>$ref</$tag>
  <Verbosity>results</Verbosity>
</fax:FaxStatusRequest>
XML
}

unless (caller) {
    die "Usage: perl examples/status.pl [message|send|broadcast REFERENCE]\n"
        if @ARGV && @ARGV != 2;
    print status_xml(@ARGV ? @ARGV : ('message', 'example-1'));
}
1;

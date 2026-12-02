package TopTable::Model::Maketext;

use strict;
use warnings;
use parent qw(CatalystX::I18N::Model::Maketext);

sub fail_with {
  my ( $self, $c, $language_handle, $msgid, $params ) = @_;

  # Log a warning so you still know which key is missing in non-en_GB lexicons
  $c->log->warn(sprintf("Missing maketext key '%s' for locale '%s', falling back to en_GB", $msgid, $c->locale || "unknown"));

  # Fall back to en_GB if we aren't already using it
  if ( !$c->locale || $c->locale ne "en_GB" ) {
    my $fallback_handle = TopTable::Maketext->get_handle("en_GB");
    if ( $fallback_handle ) {
      my $str = eval { $fallback_handle->maketext($msgid, @{$params || []}) };
      return $str if defined $str;
    }
  }

  # Last-resort fallback so a missing key never crashes the page with a 500 error
  return $msgid;
}

1;

=head1 NAME

TopTable::Model::Maketext - Maketext Catalyst model component

=head1 SYNOPSIS

See L<TopTable>.

=head1 DESCRIPTION

Maketext Catalyst model component.

=head1 AUTHOR

Chris Welch

=head1 LICENSE

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself.

=cut

1;

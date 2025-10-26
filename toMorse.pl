#!/usr/bin/perl
use strict;
use warnings;

# Morse code mapping dictionary
my %morse = (
    'A'=>'.-',    'B'=>'-...',  'C'=>'-.-.', 'D'=>'-..',   'E'=>'.',
    'F'=>'..-.',  'G'=>'--.',   'H'=>'....', 'I'=>'..',    'J'=>'.---',
    'K'=>'-.-',   'L'=>'.-..',  'M'=>'--',   'N'=>'-.',    'O'=>'---',
    'P'=>'.--.',  'Q'=>'--.-',  'R'=>'.-.',  'S'=>'...',   'T'=>'-',
    'U'=>'..-',   'V'=>'...-',  'W'=>'.--',  'X'=>'-..-',  'Y'=>'-.--',
    'Z'=>'--..',
    '0'=>'-----', '1'=>'.----','2'=>'..---','3'=>'...--','4'=>'....-',
    '5'=>'.....', '6'=>'-....','7'=>'--...','8'=>'---..','9'=>'----.',
    '.'=>'.-.-.-', ','=>'--..--','?'=>'..--..','!' => '-.-.--',
    '/'=>'-..-.',  ' '=>' ' 
);

# Input 
#my $text = shift or die "Usage: $0 'text to encode'\n";

my $text = join(' ', @ARGV) or die "Usage: $0 'plaintext'\n";
# Convert to uppercase
$text = uc $text;

# Encode each character
my @encoded;
foreach my $char (split //, $text) {
    if (exists $morse{$char}) {
        push @encoded, $morse{$char};
    } else {
        push @encoded, '?'; # unknown characters
    }
}

# Join with spaces
my $morse_code = join ' ', @encoded;
print "Plaintext: $text\n";
print "Morse Code: $morse_code\n";

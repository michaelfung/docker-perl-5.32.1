#!/usr/bin/env perl

# Lite app for testing

use Mojolicious::Lite -signatures, -async_await;
use Mojo::Promise;
use Mojo::UserAgent;
use Mojo::Server::Daemon;
use Getopt::Long;

our $start_time = time();
our $request_total = 0;
my $ua = Mojo::UserAgent->new;
my $hko_url = 'https://data.weather.gov.hk/weatherAPI/opendata/weather.php?dataType=rhrread&lang=en';
my $listen_addr = "127.0.0.1";
my $port = 3000;

GetOptions (
  "addr=s" => \$listen_addr,
	"port=i" => \$port,
)
	or die("Error in command line arguments\n");

my $server = Mojo::Server::Daemon->new(app => app, listen => [qq{http://$listen_addr:$port}]);

#$server->on(request => sub ($server, $tx) { $request_total++; });

app->hook(around_dispatch => sub ($next, $c) {
    $request_total++;
    $next->();
});

# Render template "index.html.ep" from the DATA section
get '/' => sub ($c) {
    $c->render(template => 'index');
};

get '/weather' => sub ($c) {
    $c->render_later;

    $ua->get( $hko_url
      => sub ( $ua, $tx ) {
      unless ( $tx->result->is_success ) {
        $c->render( text => 'net tx failed:'.$tx->res->message );
      }
      else {
        my $json = $tx->res->json;
        my $humid = $json->{humidity}{data}[0]{value};

        my $temp_found = 0;
        my $current_temp;
        for my $data (@{$json->{temperature}{data}}) {
            if ($data->{place} eq "Hong Kong Observatory") {
                $current_temp = $data->{value};
                $temp_found = 1;
                last;
            }
        }

        unless ($temp_found) {
            $c->render( text => 'weather data not found.' );
        }

        $c->render( json => {temperature => $current_temp, humidity => $humid});
      }
    }
  );
};

# provide openmetrics endpoint
get '/metrics' => sub($c) {
    my $ran_pressure = int(rand(1) * 100);
    my $metrics;
    my $uptime = time() - $start_time;

    ($metrics =
        qq{# HELP uptime Mojo sample app uptime in seconds
        # TYPE uptime gauge
        uptime $uptime
        # HELP request_total Total number of hits to this app
        # TYPE request_total counter
        request_total $request_total
        # HELP pressure Random number to test gauge
        # TYPE pressure gauge
        pressure $ran_pressure
        # TYPE without_help_total counter
        without_help_total 12
        # EOF
    }) =~ s/^ {1,20}//mg;;

    $c->res->headers->content_type('application/openmetrics-text; version=1.0.0; charset=utf-8');
    $c->res->body($metrics);
    $c->rendered(200);
};

$server->start;
Mojo::IOLoop->start unless Mojo::IOLoop->is_running;

__DATA__

@@ index.html.ep
<html>
<h1>Mojo Lite App</h1>
</html>

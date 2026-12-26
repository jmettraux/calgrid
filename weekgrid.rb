
#
# weekgrid.rb

grey = '#777777'
lightgrey = '#bbbbbb'
h = '3.0mm'
w = '4.5mm'
day_squares = 6

puts "<!DOCTYPE html>"
puts "<html>"
puts "<head>"
puts "<title>weekgrid.rb</title>"
puts %{
<style>
  /*
  @page {
    size: B5;
    margin: 1cm;
  }
  */
  html, body {
    /*
    width: 100%;
    max-width: 100%;
    overflow-x: hidden;
    margin: 0;
    padding: 0;
    */
  }
  body {
    font-family: monospace;
    font-size: 7pt;
    margin: 0 auto;
  }
  table {
    /*
    width: 16cm;
    */
    table-layout: fixed;
    border-collapse: collapse;
    box-sizing: border-box;
    border-bottom: 1px solid black;
    th {
      font-size: 8pt;
    }
    th, td {
      text-align: center;
      /*overflow-wrap: anywhere;*/
    }
    th.hour {
      border: 1px solid black;
    }
    th.day {
      border: 1px solid black;
    }
    th, td {
      border-bottom: 1px dotted #{lightgrey};
    }
    td.left {
      border-left: 1px solid #{grey};
    }
    td:not(.left) {
      border-left: 1px dotted #{lightgrey};
    }
    td.hour {
      border-left: 1px solid black;
      border-right: 1px solid black;
      padding: 0.14em;
    }
    td.square {
      width: #{w}; min-width: #{w}; max-width: #{w};
      height: #{h}; min-height: #{h}; max-height: #{h};
    }
    th.day {
      font-size: 7pt;
      text-align: left;
      vertical-align: top;
      padding: 0.42em;
    }
  }
</style>
  }.strip
puts "</head>"

puts "<body>"

#puts "<h1>#{t.strftime('%Y %B')}</h1>"

2.times do

  puts "<table>"

  puts "<thead>"
  print '<tr>'
  print '<th class="hour">Zeit<br>heure</th>'
  print "<th class='day' colspan='#{day_squares}'>Montag<br>lundi</th>"
  print "<th class='day' colspan='#{day_squares}'>Dienstag<br>mardi</th>"
  print "<th class='day' colspan='#{day_squares}'>Mittwoch<br>mercredi</th>"
  print "<th class='day' colspan='#{day_squares}'>Donnerstag<br>jeudi</th>"
  print "<th class='day' colspan='#{day_squares}'>Freitag<br>vendredi</th>"
  print "<th class='day' colspan='#{day_squares}'>Samstag<br>samedi</th>"
  print "<th class='day' colspan='#{day_squares}'>Sonntag<br>dimanche</th>"
  print "<th class='hour'>Zeit<br>heure</th>"
  print '</tr>'
  puts "</thead>"

  puts "<tbody>"

  24.times do |i|

    puts '<tr>'
      print "<td class='hour'>#{'%02d00' % i}</td>"
      7.times do |ci|
        day_squares.times do |qi|
          print "<td class='square #{qi == 0 ? 'left' : ''}'></td>"
        end
      end
      print "<td class='hour'>#{'%02d00' % i}</td>"
    puts '</tr>'

    puts '<tr>'
      print "<td class='hour'></td>"
      7.times do |ci|
        day_squares.times do |qi|
          print "<td class='square #{qi == 0 ? 'left' : ''}'></td>"
        end
      end
      print "<td class='hour'></td>"
    puts '</tr>'
  end

  puts "</tbody>"

  puts "</table>"
end

puts "</body>"
puts "</html>"


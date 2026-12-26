
#
# weekgrid.rb

grey = '#777777'
lightgrey = '#bbbbbb'
side = '4mm'

puts "<!DOCTYPE html>"
puts "<html>"
puts "<head>"
puts "<title>weekgrid.rb</title>"
puts %{
<style>
  html, body {
      width: 100%;
      max-width: 100%;
      overflow-x: hidden;
      margin: 0;
      padding: 0;
  }
  body {
    font-family: monospace;
    font-size: 10pt;
    margin: 0 auto;
  }
  table {
    table-layout: fixed;
    border-collapse: collapse;
    border-bottom: 1px solid black;
    th {
      font-size: 8pt;
    }
    th, td {
      text-align: center;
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
      width: #{side};
      min-width: #{side};
      height: #{side};
      min-height: #{side};
      max-height: #{side};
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
  print '<th class="day" colspan="6">Montag<br>lundi</th>'
  print '<th class="day" colspan="6">Dienstag<br>mardi</th>'
  print '<th class="day" colspan="6">Mittwoch<br>mercredi</th>'
  print '<th class="day" colspan="6">Donnerstag<br>jeudi</th>'
  print '<th class="day" colspan="6">Freitag<br>vendredi</th>'
  print '<th class="day" colspan="6">Samstag<br>samedi</th>'
  print '<th class="day" colspan="6">Sonntag<br>dimanche</th>'
  print '<th class="hour">Zeit<br>heure</th>'
  print '</tr>'
  puts "</thead>"

  puts "<tbody>"

  25.times do |i|
    c = i == 24 ? 'lastrow' : ''
    puts '<tr>'
      print "<td class='hour'></td>"
      7.times do |ci|
        print "<td class='left square #{c}'></td>"
        print "<td class='square #{c}'></td>"
        print "<td class='square #{c}'></td>"
        print "<td class='square #{c}'></td>"
        print "<td class='square #{c}'></td>"
        print "<td class='square #{c}'></td>"
      end
      print "<td class='hour'></td>"
    puts '</tr>'
    puts '<tr>'
      print "<td class='hour'>#{'%02d00' % i}</td>"
      7.times do |ci|
        print "<td class='left square #{c}'></td>"
        print "<td class='square #{c}'></td>"
        print "<td class='square #{c}'></td>"
        print "<td class='square #{c}'></td>"
        print "<td class='square #{c}'></td>"
        print "<td class='square #{c}'></td>"
      end
      print "<td class='hour #{c}'>#{'%02d00' % i}</td>"
    puts '</tr>'
  end

  puts "</tbody>"

  puts "</table>"
end

puts "</body>"
puts "</html>"


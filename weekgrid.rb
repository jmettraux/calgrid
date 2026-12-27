
#
# weekgrid.rb

# print at 63% scale in Chrome

grey = '#777777'
lightgrey = '#e0e0e0'
noongrey = '#dddddd'
hh = '3.0mm'
ww = '4.9mm'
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
      font-size: 6pt;
      border: 1px solid black;
      padding: 0 0.7em;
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
      width: #{ww}; min-width: #{ww}; max-width: #{ww};
      height: #{hh}; min-height: #{hh}; max-height: #{hh};
      color: #{grey};
    }
    th.day {
      font-size: 7pt;
      text-align: left;
      vertical-align: top;
      padding: 0.42em;
    }
    td.square.h6a, td.square.h12a, td.square.h13a, td.square.h18a {
      border-top: 1px solid #{noongrey};
    }
    tr.top {
      th {
        border: 0;
        font-weight: normal;
        padding-bottom: 0.77em;
      }
      th.army {
        text-align: left;
      }
      th.title {
        font-weight: bold;
        text-align: center;
      }
      th.form {
        text-align: right;
      }
    }
  }
</style>
  }.strip
puts "</head>"

puts "<body>"

#puts "<h1>#{t.strftime('%Y %B')}</h1>"

2.times do |ti|

  puts "<table>"

  puts "<thead>"
  tcs = 2 + 7 * day_squares
  cs = tcs / 3
  cs1 = tcs - 2 * cs
  print '<tr class="top">'
  puts   "<th class='army' colspan='#{cs}'>SCHWEIZERISCHE ARMEE / ARMEE SUISSE</th>"
  puts   "<th class='title' colspan='#{cs1}'>ARBEITSPLAN / PLAN DE TRAVAIL</th>"
  puts   "<th class='form' colspan='#{cs}'>Form 6.17</th>"
  puts '<tr>'
  print '<tr>'
  print   '<th class="hour">Zeit<br>heure</th>'
  print   "<th class='day' colspan='#{day_squares}'>Montag<br>lundi</th>"
  print   "<th class='day' colspan='#{day_squares}'>Dienstag<br>mardi</th>"
  print   "<th class='day' colspan='#{day_squares}'>Mittwoch<br>mercredi</th>"
  print   "<th class='day' colspan='#{day_squares}'>Donnerstag<br>jeudi</th>"
  print   "<th class='day' colspan='#{day_squares}'>Freitag<br>vendredi</th>"
  print   "<th class='day' colspan='#{day_squares}'>Samstag<br>samedi</th>"
  print   "<th class='day' colspan='#{day_squares}'>Sonntag<br>dimanche</th>"
  print   "<th class='hour'>Zeit<br>heure</th>"
  puts '</tr>'
  puts "</thead>"

  puts "<tbody>"

  24.times do |i|

    puts '<tr>'
      t = i == 0 ? '' : ('%02d00' % i)
      print "<td class='hour'>#{t}</td>"
      7.times do |ci|
        day_squares.times do |qi|
          print "<td class='square #{qi == 0 ? 'left' : ''} h#{i}a'>"
          if qi == (day_squares - 1)
            print i.to_s \
              if i > 0 && [ 6, 12, 13, 18, 20 ].include?(i) && ci == 1
            print i.to_s \
              if i > 0 && [ 3, 9, 15, 21 ].include?(i) && ci == 2
            print i.to_s \
              if i > 0 && (i % 2) == 0 && ci == 4
          end
          print '</td>'
        end
      end
      print "<td class='hour'>#{t}</td>"
    puts '</tr>'

    puts '<tr>'
      print "<td class='hour'></td>"
      7.times do |ci|
        day_squares.times do |qi|
          print "<td class='square #{qi == 0 ? 'left' : ''} h#{i}b'></td>"
        end
      end
      print "<td class='hour'></td>"
    puts '</tr>'
  end

  puts "</tbody>"

  puts "</table>"

  puts "<br>" if ti == 0
end

puts "</body>"
puts "</html>"


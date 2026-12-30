BRACKET TOOL - SETUP AND USE
============================
Version 8. Free, by Kevin Clevenger (see LICENCE at the end).

QUICK START
-----------
  1. Download "Bracket Tool.zip" from the Releases page and unzip it
     (right-click the zip -> Properties -> tick Unblock -> OK first, then
     Extract All). node.exe is already inside: nothing to install.
  2. Double-click "Open Bracket Tool.bat". Windows may say "Windows
     protected your PC": click More info -> Run anyway (it's a plain
     script, the black window is the tool running).
  3. In OBS add a Browser source: http://127.0.0.1:8094/overlay, 1920 x 1080.
  4. Make your first bracket: see YOUR FIRST BRACKET below.
  The full setup steps are under SETUP ON A NEW COMPUTER.


One tool for showing a tournament bracket in OBS. You run it from its
controls: a window of their own (Open Bracket Tool.bat) or a dock inside
OBS. This guide calls the controls "the dock" either way. The bracket
can come from two places, picked at the top of the dock:

  Manual bracket        You type the teams and click the scores yourself.
                        Any number of teams from 2 to 32. Single
                        elimination, single elimination with a 3rd place
                        match, or double elimination. Team logos. Up to 12
                        manual brackets can be stored at the same time.

  start.gg / Challonge  You paste the bracket link. Players, scores and who
                        advanced fill in by themselves and are checked every
                        10 seconds. Any size of single or double elimination
                        bracket. No account or API key needed.

Nothing else is needed: no other app, account or internet connection
(only start.gg / Challonge brackets need the internet). The colors,
message and corner logo are set in the dock (Options -> Look of the
overlay).

If start.gg or Challonge is wrong or behind, any match can be overridden by
hand in the dock.

WHAT'S IN THIS FOLDER
---------------------
  Start Bracket Tool.bat       Double-click to start the tool.
  Open Bracket Tool.bat        Double-click to open the controls in a window
                               of their own (starts the tool if needed).
  bracket-tool-server.js       The program (don't edit).
  dock.html                    The controls: shown in the OBS dock and in
                               the own window.
  overlay\bracket-tool.html    The bracket overlay page. OBS loads it from
                               the tool: http://127.0.0.1:8094/overlay
  overlay\fonts\               The font the overlay uses.
  logos\                       Team logos and the corner logo. Uploads land
                               here, and you can drop image files in here
                               yourself.
  data\bracket-tool.json       Your manual brackets, links and settings
                               (saved automatically). Delete it to start
                               fresh.


SETUP ON A NEW COMPUTER (one time)
----------------------------------
1. Install OBS Studio (https://obsproject.com) if it isn't on the PC yet.

2. Give the tool Node.js. The download from the Releases page already
   has node.exe in the folder: skip this step. Otherwise pick ONE of these:

   a. Portable (nothing to install): put node.exe in this folder.
        - Go to https://nodejs.org/en/download
        - Choose the LTS version, Windows, x64.
        - Download the "Standalone Binary (.zip)" - not the installer.
        - Open the zip and copy the one file node.exe into this
          "Bracket Tool" folder, next to "Start Bracket Tool.bat".
      The folder is then self-contained: copy it to another PC and it
      works there too.

   b. Install Node.js:
        - Go to https://nodejs.org
        - Download the "LTS" version and install it with the default
          options.

   If node.exe is in the folder it is used; otherwise the installed one.

3. Keep the unzipped "Bracket Tool" folder somewhere it can stay, for
   example Documents or the Desktop (not inside the zip itself). To use it
   on another PC, copy the whole folder. Start it once (Open Bracket
   Tool.bat) for the next steps.

4. In OBS, add the bracket as a browser source:
     - Sources -> + -> Browser, name it "Bracket"
     - Local file:  UNCHECKED
     - URL:         http://127.0.0.1:8094/overlay
     - Width:       1920
     - Height:      1080
     - Click "Refresh cache of current page", then OK.

   For a source that always shows one bracket, add to the end of the URL:
     ?manual=2   always manual bracket 2
     ?slot=3     always start.gg / Challonge slot 3

5. Only if you want the controls inside OBS (most people can skip this and
   use Open Bracket Tool.bat). In OBS, add the dock:
     - Top menu: Docks -> Custom Browser Docks...
     - Dock Name: Bracket Tool
     - URL:       http://127.0.0.1:8094/
     - Click Apply, then Close. Drag the dock wherever you want it.

6. In the dock, open Options -> Look of the overlay and set your colors,
   message and corner logo (see LOOK OF THE OVERLAY below).

EVERY STREAM
------------
1. Double-click "Open Bracket Tool.bat" (or "Start Bracket Tool.bat" if
   you use the OBS dock). Leave the black window open while streaming.
   Closing it stops the tool, and the bracket disappears from OBS.
2. Open OBS.

If the dock says "Server not running", do step 1. The dock reconnects by
itself within a few seconds. If the bracket in OBS stays empty after the
tool is started, click the source in OBS and press Refresh (or
right-click it -> Refresh).


YOUR FIRST BRACKET
------------------
1. In the dock, click "Manual bracket" at the top (the green button is
   what's on screen).
2. Settings tab: type the number of teams and press Enter, pick the
   bracket type, type the title (for example "Spring Playoffs") and pick
   the match lengths (best of 1 / 3 / 5 / 7).
3. Teams tab: type the schools in SEED order (seed 1 = the best team; the
   tool works out who plays whom). Or click "Paste a team list...", paste
   the names one per line and click "Fill teams". Logos are optional: pick
   one or click Upload.
4. Matches tab: each time a team wins a game, press + on that team's row. When it
   has won the series it moves on by itself. Pressed the wrong one? Press -.
5. OBS shows each change within a few seconds.
Using start.gg or Challonge instead? Click "start.gg / Challonge" at the
top of the dock, paste the bracket link on the Bracket tab and click Load
(see START.GG / CHALLONGE below).


LOOK OF THE OVERLAY
-------------------
Options button (top right of the dock) -> Look of the overlay.

  The six colors     Match card, team names, accent (winner bar and the
                     lines between matches), score box, title and round
                     names, and the message. Changes show on the overlay
                     within a few seconds. "Default colors" puts all six
                     back to the original black / white / green.
  Message            The small line above the bracket title. Blank = none.
  Corner logo        Any image in the logos folder, or Upload a new one.
                     It sits in the bottom right corner of the overlay.

The look is the same for every bracket and every overlay source.
(Two more settings on that page are only for EsportsDash users: see IF
YOU ALSO USE ESPORTSDASH near the end.)


OWN WINDOW
----------
"Open Bracket Tool.bat" opens the same controls as the OBS dock in a
Microsoft Edge window of their own, without tabs or an address bar. Drag
it to a second monitor or make it full screen.
  - If the tool isn't running yet, the black "Bracket Tool" window is
    started first. Leave that black window open while streaming.
  - The dock and the own window can be open at the same time; a change in
    one shows up in the other within a few seconds.
  - Wider than about 900 pixels, the Matches tabs show the bracket as
    columns (one per round), upper / winners bracket on top and lower /
    losers bracket underneath. Scroll sideways if a big bracket doesn't fit.
  - Without Edge, the controls open in the normal browser instead.
  - Another way: in any browser on this PC, go to http://127.0.0.1:8094/
  - Only one Bracket Tool can run at a time (port 8094). If another copy
    is already running, the window shows that copy's controls: close its
    black window first.

Everything is remembered between streams: the source you picked, every
manual bracket with its teams and scores, and the bracket links.


PICKING WHERE THE BRACKET COMES FROM
------------------------------------
The three buttons at the top of the dock say what the main overlay shows.
The green one is on screen. Switching doesn't lose anything: the manual
brackets and the links are all kept.

  Manual bracket         The manual bracket open in the dock (or the
                         manual rotation, if it is ticked).
  start.gg / Challonge   The slot open in the dock (or the slot rotation,
                         if it is ticked).
  Both                   Rotates through every manual bracket and every
                         loaded slot that has "Include this bracket in the
                         rotation" ticked: the manual brackets first, then
                         the slots, each in list order. Each bracket stays
                         on screen for the seconds set on its own side
                         (Settings tab for manual, Bracket tab for slots).
                         The two "Rotate through..." checkboxes are not
                         needed for this.

While "Both" is green, an "Edit:" switch underneath picks which side the
dock shows, manual brackets or start.gg / Challonge.

"On screen:" under the buttons always says which bracket the main overlay
is showing right now.


MANUAL BRACKET
--------------
Several manual brackets (the list at the top of the dock)
  Up to 12 manual brackets can be stored, each with its own teams, logos,
  scores, size, type, title and match lengths. The list shows each one's
  number, title, size and type. The Matches, Teams and Settings tabs
  always work on the bracket picked in the list.

    - Pick a bracket in the list to open it. The open bracket is the one
      the main overlay shows (while "Manual bracket" is green).
    - "+ New" adds an empty bracket and opens it.
    - "Copy" adds a copy of the open bracket (teams, settings and scores),
      handy when the same schools play a second game. Change its title on
      the Settings tab.
    - "Remove" deletes the open bracket. If it is the only one, it is
      emptied instead. Numbers never change: removing bracket 2 leaves
      brackets 1 and 3.
    - ▲ and ▼ move the open bracket up or down the list. The list order
      is the rotation order. Moving a bracket doesn't change its number.

  One OBS source per manual bracket
    Add ?manual=NUMBER to the end of the overlay URL to make a source that
    always shows that manual bracket, whatever the dock is set to. For
    manual bracket 2:
      http://127.0.0.1:8094/overlay?manual=2
    The Settings tab shows the number of the open bracket. These sources
    keep working while the main overlay shows a start.gg / Challonge
    bracket.

  Rotation (bottom of the Settings tab)
    Tick "Rotate through the manual brackets instead of showing one" and
    the main overlay shows each manual bracket in turn. Pick the seconds
    per bracket. Untick "Include this bracket in the rotation" on a
    bracket to leave it out. Sources with ?manual=NUMBER never rotate.
    This works the same as the rotation for start.gg / Challonge brackets,
    and the two have separate settings.

Settings tab (start here for a new event)
  - Number of teams: anything from 2 to 32. Type it and press Enter.
  - Bracket type:
      Single elimination              Lose once and you're out.
      Single elimination + 3rd place  The same, plus a 3rd place match
                                      between the semifinal losers (needs
                                      at least 4 teams).
      Double elimination              Upper and lower bracket, grand final
                                      with a reset match if needed.
    Changing the number of teams or the type sets every score back to 0-0.
    Team names and logos stay.
  - Title shown on the overlay (default "Playoffs").
  - Match length: best of 1 / 3 / 5 / 7 for each stage of the bracket.
    (Bo3 = first to 2 wins, Bo5 = first to 3, Bo7 = first to 4.)
      Single elimination: Early rounds, Semifinals, Grand Final, 3rd Place.
      Double elimination: Upper Bracket, Upper Final, Lower Bracket,
                          Lower Final, Grand Final.
    Only the stages your bracket has are shown.
  - "Reset all scores" keeps the teams and sets every score to 0-0.
  - "Clear teams & scores" empties everything for a new event.

Teams tab
  - Enter the teams in SEED order: seed 1 is the best team, seed 2 the
    second best, and so on. You do not work out the pairings yourself.
  - The tool places the seeds so the best teams can only meet late:
      4 teams:   1 v 4,  2 v 3
      8 teams:   1 v 8,  4 v 5,  2 v 7,  3 v 6
      16 teams:  1 v 16, 8 v 9,  4 v 13, 5 v 12,
                 2 v 15, 7 v 10, 3 v 14, 6 v 11
    Seeds 1 and 2 are on opposite sides and can only meet in the final.
  - Byes: if the number of teams isn't 2, 4, 8, 16 or 32, the top seeds
    skip the first round. With 6 teams, seeds 1 and 2 start in the
    semifinals; 3 v 6 and 4 v 5 play first. With 5 teams, only 4 v 5 plays
    in the first round.
  - Under each team you can see the match it starts in, and "(bye before
    it)" if it skips a round.
  - Pick a logo from the list, or click Upload to add one.

  Paste a team list
    Click "Paste a team list...", paste the names one per line in seed
    order (seed 1 first) and click "Fill teams". A list copied from a
    spreadsheet works too; seed numbers in front ("1.", "1)", "Seed 1:")
    or in their own column are left out.
      - "Set the number of teams to the number of lines" changes the
        bracket size to fit the list (every score goes back to 0-0).
      - "Pick logos from the logos folder by name" finds each school's
        logo from the words in its name: "Riverside HS" finds
        "Riverside High School.png", "Lakeview HS" finds
        "lakeview no bg.png". Words like HS, High School, Esports, Logo
        and No BG don't count. Under the box it says which teams got no
        logo; pick those by hand afterwards.
    If matches already have scores and the size stays the same, you are
    asked whether to reset the scores too.

Matches tab
  - Use + and - to change scores.
  - When a team reaches the wins needed, they move on automatically.
  - Made a mistake? Click - to fix it. If a different team ends up
    advancing, later matches that changed go back to 0-0.
  - Fixing a typo in a team name never resets any scores.
  - "Up next" on a match marks it on the overlay with an UP NEXT tag and
    a frame in the accent color, until a score is entered (then it shows
    LIVE). Click it again to remove the mark. One match per bracket can be
    Up Next; marking another moves the mark.

How double elimination works
  - Everyone starts in the Upper Bracket. Losing an upper bracket match
    drops you to the Lower Bracket. Losing a lower bracket match knocks
    you out.
  - Teams dropping out of the upper bracket are placed in the lower bracket
    in a mixed-up order, so in the early rounds nobody is sent straight
    back against the team they just played.
  - The Upper Final winner plays the Lower Final winner in the Grand Final.
  - If the Upper Bracket team wins the Grand Final, they're champions.
  - If the Lower Bracket team wins, both teams now have one loss, so the
    Grand Final Reset is played to decide the champion. The reset match
    only fills in when it's needed. Otherwise it's hidden on the overlay.
  - The Lower Final loser finishes 3rd.

On the overlay
  - A match that has a score entered but no winner yet is marked LIVE.
  - A match marked "Up next" shows UP NEXT until it starts.


HOW THE BRACKET LOOKS (ALL SOURCES)
-----------------------------------
  - One column per round, first round on the left, final on the right,
    with the round name above each column.
  - Each match is a card with two team rows: name on the left, score on
    the right. All cards are the same size.
  - Each match sits half way between the two matches that feed it, and
    lines show where the winner goes, so the spacing grows each round.
  - Byes: a team that skips the first round is drawn where it would have
    been if that match existed. With 7 teams, seed 1's semifinal sits
    above the 4 v 5 match and the line steps up into it.
  - Double elimination: upper bracket on top, lower bracket underneath,
    grand final on the right between the two.
  - The winner's row is highlighted. A match being played has a red frame
    and a LIVE tag. Teams that aren't decided yet show TBD.
  - The 3rd place match and the grand final reset sit under the final with
    their own name.
  - Everything is sized to fit the screen below the title: small brackets
    get large cards, big ones shrink. Long names are cut off with "...".
  - The background is transparent, so it sits over the stream.

START.GG / CHALLONGE
--------------------
Bracket tab

  Bracket slot (several brackets at the same time)
    Each slot holds one linked bracket with its own link, settings and
    overrides. Up to 12 slots. Every loaded slot is checked every 10
    seconds, whether or not it is on screen.

    - "+ Add" makes a new empty slot. Paste a link into it and click Load.
    - The list switches between slots. The slot you have open is the one
      the main overlay shows.
    - "Remove" deletes the open slot. Slot numbers never change: removing
      slot 2 leaves slots 1 and 3.
    - ▲ and ▼ move the open slot up or down the list. The list order is
      the rotation order. Moving a slot doesn't change its number.

    One OBS source per bracket
      Add ?slot=NUMBER to the end of the overlay URL to make a source that
      always shows that slot, whatever the dock is set to. For slot 2:
        http://127.0.0.1:8094/overlay?slot=2
      Make one browser source (or scene) per bracket and cut between them
      in OBS. These sources keep working while the main overlay shows the
      manual bracket.

    Rotation (bottom of the Bracket tab)
      Tick "Rotate through the brackets instead of showing one" and the
      main overlay shows each loaded slot in turn. Pick the seconds per
      bracket. Untick "Include this bracket in the rotation" on a slot to
      leave it out. Sources with ?slot=NUMBER never rotate.

  Bracket link
    Open the bracket on the site and copy the link from the browser's
    address bar, paste it in and click Load.
      start.gg:   https://www.start.gg/tournament/NAME/event/EVENT/brackets/123/456
      Challonge:  https://challonge.com/9kfga8t4
    A start.gg link to just the event or the tournament also works. If it
    has more than one bracket, a "Which bracket?" list appears.
    A Challonge bracket has to be public. It can be loaded before the
    tournament is started.

  Status box
    Shows the event name, how many matches are finished and when the site
    was last checked. A green bar means it's working. A red bar shows what
    went wrong (for example no internet). The overlay keeps showing the
    last data it received until the connection comes back.

  Title on the overlay
    Leave it blank to use the tournament name from the site.

  Rounds to show
    Auto            Shows the top 8. While the top 8 hasn't started yet it
                    shows the top 16 (or top 32) instead. It switches by
                    itself as the event moves on.
    Top 4 / 8 / 16 / 32
                    Always show that part of the bracket.
    Whole bracket   Everything, finished matches included. Big brackets
                    shrink to fit, so the text gets small. For very big
                    brackets use "Side" to show half at a time.

  Side
    Winners + losers, winners only, or losers only. The grand final is
    always shown.

  Show team / sponsor tags in names (start.gg only)
    On:  "LSW | CupcakeMK"     Off: "CupcakeMK"

  Clear bracket
    Empties the overlay.

Matches tab (overriding by hand)
  Lists every match of the loaded bracket as the site reports it.

  - Click "Override" on a match, type the two names and scores, pick who
    won (or "No winner yet") and click "Save override".
  - An overridden match gets an orange border and "Overridden". It ignores
    the site until you remove the override. Every other match keeps
    updating.
  - "Edit" changes an override. "Remove override" goes back to what the
    site says. "Clear all overrides" removes all of them.
  - An override does NOT move the winner into the next match. The site
    decides who is in later matches, so override the next match too if it
    is also wrong.
  - Scores can be a number or short text such as DQ or W.
  - Overrides are dropped when you load a different bracket.
  - If the site can't be reached, the overlay keeps the last data and you
    can still override on top of it.
  - "Up next" on a match that hasn't started marks it on the overlay with
    an UP NEXT tag, until the site reports it in progress or finished.
    Click it again to remove the mark. The mark is dropped when you load
    a different bracket.

What the overlay shows for a linked bracket
  - The winner of each finished match is highlighted.
  - Scores are the game counts reported on the site. If only a winner was
    reported, it shows W and L. A disqualification shows DQ.
  - A match in progress has a red frame and a LIVE tag.
  - Spots that aren't decided yet show TBD. Byes are left out.
  - The Grand Final Reset disappears if the winners bracket player wins the
    first grand final.
  - No logos: the sites don't provide them.


CHAMPION BANNER (ALL SOURCES)
-----------------------------
Settings: Options button (top right of the dock) -> Champion banner.

  - When the last match of a bracket is decided, a big CHAMPION card
    comes up over the bracket with the winner's name, logo (manual
    brackets) and the bracket title. After the seconds you pick it closes
    and a small "CHAMPION | name" tag stays in the top left corner while
    that bracket is on screen.
  - The last match is the grand final. In double elimination: the grand
    final when the upper bracket team wins it, otherwise the grand final
    reset.
  - The big card only comes up when the champion is decided while the
    overlay is watching, or when a rotating bracket comes back round after
    it was won off screen. If OBS reloads the page, a bracket that was
    already won just gets the small tag.
  - "Show the big banner again" brings it back up (for example after a
    break), "Hide the big banner now" closes it early.
  - Untick "Show the champion when a bracket is won" to turn it all off.
  - Fixing a score so the final isn't won any more removes the champion.
  - The Options page says the champion of the bracket on screen. If that
    bracket isn't finished, "Show the big banner again" has nothing to
    show and says so. With rotation or "Both", that is whichever bracket
    is on screen at the moment you click.


STREAM DECK / COMPANION
-----------------------
The tool can be controlled with simple web links, so a Stream Deck or
Bitfocus Companion button can press them. The tool must be running on the
same PC as the Stream Deck software or Companion.

  Stream Deck   Add a "Website" action, paste the link and tick
                "GET request in background" (otherwise a browser opens).
  Companion     Add the "Generic HTTP" connection and use a GET action
                with the link.

The Options button in the dock lists every link with a Copy button,
including score and Up Next links for every match of the open manual
bracket and Up Next links for the open slot. The main ones:

  http://127.0.0.1:8094/cmd/next             next bracket on the main overlay
  http://127.0.0.1:8094/cmd/prev             previous bracket
  http://127.0.0.1:8094/cmd/source/manual    show manual brackets
  http://127.0.0.1:8094/cmd/source/site      show start.gg / Challonge
  http://127.0.0.1:8094/cmd/source/both      rotate through both
  http://127.0.0.1:8094/cmd/rotate/toggle    rotation on / off (also /on, /off)
  http://127.0.0.1:8094/cmd/champion/show    champion banner again
  http://127.0.0.1:8094/cmd/champion/hide    close the champion banner

  Scores, manual bracket 1, Quarterfinal 1 (the match names are on the
  Options page; w1m1 is the first match of round 1):
  http://127.0.0.1:8094/cmd/score?bracket=1&match=w1m1&team=1&add=1
    team=1 is the top team, team=2 the bottom team; add=1 adds a win,
    add=-1 takes one away. A score link works like + and - in the dock:
    it does nothing once the match is won, and fixing a score moves teams
    on or back the same way.

  Up Next: http://127.0.0.1:8094/cmd/upnext?bracket=1&match=w3m1
    Pressing it again removes the mark. For a start.gg / Challonge slot:
    /cmd/upnext?slot=2&match=NUMBER (copy it from the Options page).

  "Next bracket": while the main overlay is rotating it skips to the next
  bracket in the rotation; otherwise it opens the next bracket in the list
  of the side that is on screen (the dock follows).

Each link answers with a line of text saying what it did, or "Not done:"
and why. Changes made with a Stream Deck show up in the dock within a few
seconds.


IF YOU ALSO USE ESPORTSDASH (OPTIONAL)
--------------------------------------
Skip this section if you don't use the EsportsDash app: the Bracket Tool
doesn't need it.

Look of the overlay (Options -> Look of the overlay)
  Colors, message and corner logo
    "Always the ones below"            (the default) EsportsDash is never
                                        used, even when it's running.
    "From EsportsDash while it's       While the EsportsDash app is open,
     running, otherwise the ones        its colors, message and logo are
     below"                             used, as before; when it isn't, the
                                        ones set here.
  Copy the look from EsportsDash
                     With the EsportsDash app running, one click copies its
                     six colors, message and corner logo into the settings
                     below (the logo is saved in the logos folder as
                     "EsportsDash ....png") and picks "Always the ones
                     below". After that the app isn't needed for the look.
                     Click it again if you change the look in the app.

Keeping the bracket page inside the EsportsDash app (instead of setup step 4)
   Copy overlay\bracket-tool.html into
     %APPDATA%\esportsdashboard\uploads\overlays\esportsdash.default\html
   and use the URL
     http://localhost:8081/overlays/esportsdash.default/html/bracket-tool.html
   instead. Then the app's own bracket shows while this tool is closed.
   Copy the page again after every new version.

The safety net (tool not running)
With the normal setup (OBS loads http://127.0.0.1:8094/overlay) there is
no safety net: if the tool is closed, the bracket source is empty.

Only if you keep the overlay page inside the EsportsDash app ("Keeping the
bracket page inside the EsportsDash app" above): if the Bracket Tool isn't running,
the overlay shows the EsportsDash app's own bracket within a few seconds:
8 teams, single elimination, with the 3rd place match filled from the
semifinal losers. When the tool is started again the overlay switches back
by itself.

  - This only helps if the bracket page in the EsportsDash app has your
    teams in it. If it's empty, viewers see an empty 8 team bracket.
  - The app's bracket counts a match as won at 2 wins (best of 3). For
    best of 5 add ?wins=3 to the end of the OBS source URL, for best of 7
    add ?wins=4.
  - The page in the app has to be copied again after every new version.
  - The app only has one bracket, so every overlay source shows the same
    one while the tool is down, including sources with ?slot=NUMBER or
    ?manual=NUMBER.

Overlay shows the wrong bracket (8 teams you didn't enter)
  - That's the safety net (only with the page kept in EsportsDash): the
    tool isn't running. Start it (Every stream, step 1).


TROUBLESHOOTING
---------------
Dock shows a red line "OBS is showing an older overlay page"
  - A browser source in OBS loads an old copy of the overlay page (from an
    older Bracket Tool, or a copy kept inside the EsportsDash app), which
    doesn't get the Look settings. Change that source's URL to
    http://127.0.0.1:8094/overlay (Setup step 4) and click "Refresh cache
    of current page". The red line goes away within 15 seconds.

Champion banner doesn't come up
  - Check the "older overlay page" red line above first.
  - The bracket on screen has to be finished (see CHAMPION BANNER).

Overlay is empty
  - Check the dock: is the right source green at the top? For a link, is a
    bracket loaded with a green bar?
  - Is the tool running (the black window open)? With the normal setup the
    bracket is empty while it's closed.
  - Make sure the OBS source URL is http://127.0.0.1:8094/overlay
    (Setup step 4).
  - In OBS, open the bracket source properties and click "Refresh cache of
    current page". If the source was added while the tool was closed,
    this is needed once after starting it.

"That link isn't a single or double elimination bracket"
  - Pools, swiss and round robin can't be shown as a bracket. Use the link
    of the elimination bracket.

A linked match looks wrong or is behind
  - The overlay shows what's entered on the site, up to about 10 seconds
    late. If the site itself is wrong, override the match on the Matches
    tab.

Black window says "Port 8094 is already in use"
  - The tool is already running in another window. Use that one, or close
    it and start again.

Black window says "Node.js was not found"
  - Do setup step 2 (copy node.exe into this folder, or install Node.js),
    then start it again.

Colors, message or corner logo aren't the ones set in the dock
  - Only with EsportsDash: in Options -> Look of the overlay, "From
    EsportsDash while it's running" lets the app's look win while it is
    open. Pick "Always the ones below" (the default) to use the dock's.
  - Check for the red "older overlay page" line above.


LICENCE
-------
Bracket Tool, Copyright (c) 2026 Kevin Clevenger.
Creative Commons Attribution-NonCommercial 4.0 (CC BY-NC 4.0): free to use,
share and change for your school; keep the credit; nobody may sell it or
charge for it. No warranty. Details and the exceptions (node.exe, the
Rajdhani font) are in the Licences folder.

Dim Message, Title, Default, linkInput, cmd, videoArg
Set objHTML = CreateObject("htmlfile")
linkInput = objHTML.ParentWindow.ClipboardData.GetData("text")
videoArg="yt-dlp -x --audio-format mp3"
cmd = videoArg & " """ & linkInput & """"

If linkInput = "" Then Wscript.Quit

Dim objShell
Set objShell = Wscript.CreateObject ("Wscript.shell")
objShell.Run cmd

Call MsgBox("Downloading audio from " & linkInput,0,Title)
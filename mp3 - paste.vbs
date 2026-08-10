Dim Message, Title, Default, linkInput, cmd, videoArg
Message = "Enter the link to download as MP3"
Title = "yt-dlp MP3"
Default = ""
linkInput = InputBox(Message, Title, Default)
videoArg="yt-dlp -x --audio-format mp3"
cmd = videoArg & " """ & linkInput & """"

If linkInput = "" Then Wscript.Quit

Dim objShell
Set objShell = Wscript.CreateObject ("Wscript.shell")
objShell.Run cmd

Call MsgBox("Downloading audio from " & linkInput,0,Title)
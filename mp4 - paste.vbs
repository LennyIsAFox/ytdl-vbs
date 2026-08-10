Dim Message, Title, Default, linkInput, cmd, videoArg
Message = "Enter the link to download as MP4"
Title = "yt-dlp MP4"
Default = ""
linkInput = InputBox(Message, Title, Default)
videoArg="yt-dlp -f ""bv*[height<=1080][ext=mp4]+ba[ext=m4a]/b[height<=1080][ext=mp4] / bv*+ba/b"""
cmd = videoArg & " """ & linkInput & """"

If linkInput = "" Then Wscript.Quit

Dim objShell
Set objShell = Wscript.CreateObject ("Wscript.shell")
objShell.Run cmd

Call MsgBox("Downloading video from " & linkInput,0,Title)
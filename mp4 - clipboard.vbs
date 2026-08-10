Dim linkInput, cmd, videoArg
Set objHTML = CreateObject("htmlfile")
linkInput = objHTML.ParentWindow.ClipboardData.GetData("text")
videoArg="yt-dlp -f ""bv*[height<=1080][ext=mp4]+ba[ext=m4a]/b[height<=1080][ext=mp4] / bv*+ba/b"""
cmd = videoArg & " """ & linkInput & """"

If linkInput = "" Then Wscript.Quit

Dim objShell
Set objShell = Wscript.CreateObject ("Wscript.shell")
objShell.Run cmd

Call MsgBox("Downloading video from " & linkInput,0,Title)
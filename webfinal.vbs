Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")

' ➤ Get current script directory
scriptDir = objFSO.GetParentFolderName(WScript.ScriptFullName)

' ➤ Define EXE path
exeName = "WebBrowserPassView.exe"
exePath = scriptDir & "\" & exeName

' ➤ Define expected HTML output filename
htmlFile = scriptDir & "\report.html"
copyFile = scriptDir & "\report_copy.html"  ' duplicate file name

' ➤ Run the EXE
objShell.Run Chr(34) & exePath & Chr(34)
WScript.Sleep 2000  ' Let the GUI load

' ➤ Bring it to focus
objShell.AppActivate exeName
WScript.Sleep 1000

' ➤ Open View > HTML Report - All Items
objShell.SendKeys "%v"  ' Alt+V
WScript.Sleep 500
objShell.SendKeys "{DOWN}"
WScript.Sleep 200
objShell.SendKeys "{DOWN}"
WScript.Sleep 200
objShell.SendKeys "{DOWN}"
WScript.Sleep 200
objShell.SendKeys "{DOWN}"
WScript.Sleep 200
objShell.SendKeys "{ENTER}"
WScript.Sleep 2000  ' Wait for HTML file generation

' ➤ Wait until report.html exists (max 10 seconds)
waitTime = 0
Do Until objFSO.FileExists(htmlFile) Or waitTime > 10000
    WScript.Sleep 500
    waitTime = waitTime + 500
Loop

If objFSO.FileExists(htmlFile) Then
    ' ➤ Copy the report.html file to a new file (persist the copy)
    If objFSO.FileExists(copyFile) Then objFSO.DeleteFile copyFile, True
    objFSO.CopyFile htmlFile, copyFile

    ' ➤ Now close the EXE window BEFORE opening or doing anything else
    objShell.AppActivate exeName
    WScript.Sleep 500
    objShell.SendKeys "%{F4}"
End If

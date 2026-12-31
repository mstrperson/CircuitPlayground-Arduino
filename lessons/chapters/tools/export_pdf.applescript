-- Makes a PDF beside every Word file in build/student and build/teacher, with
-- page numbers at the foot.
--
--     osascript lessons/chapters/tools/export_pdf.applescript
--     osascript lessons/chapters/tools/export_pdf.applescript Chapter02
--
-- With a name, only the files that start with it.
--
-- Word for Mac asks permission, in a dialog, for a file outside its own folder,
-- so each one is copied in, exported there, and the PDF copied back, the way
-- Processing-Sprite's finish_book.applescript does it.  It closes only the files
-- it opened.

on run argv
	set wanted to ""
	if (count of argv) > 0 then set wanted to item 1 of argv
	set tools to POSIX path of ((path to me as text) & "::")
	set work to (POSIX path of (path to home folder)) & "Library/Containers/com.microsoft.Word/Data/cp_editions/"
	do shell script "mkdir -p " & quoted form of work
	set made to 0
	repeat with edition in {"student", "teacher"}
		set folderPath to tools & "../build/" & edition & "/"
		set names to paragraphs of (do shell script "cd " & quoted form of folderPath & " 2>/dev/null && ls *.docx 2>/dev/null | grep -v '^~' || true")
		repeat with n in names
			if (n as text) is not "" and (wanted is "" or (n as text) starts with wanted) then
				my export(folderPath, n as text, work)
				set made to made + 1
			end if
		end repeat
	end repeat
	if made is 0 then error "No Word files to export" & (" " & wanted)
	return "exported " & made & " PDFs"
end run

on export(folderPath, docName, work)
	set pdfName to (text 1 thru -6 of docName) & ".pdf"
	do shell script "cp " & quoted form of (folderPath & docName) & " " & quoted form of (work & docName)
	tell application "Microsoft Word"
		open (POSIX file (work & docName))
		set d to active document
		if name of d is not docName then error "Word opened " & (name of d) & ", expected " & docName
		try
			set ft to get footer section 1 of d index header footer primary
			create new field text range (text object of ft) field type field page
			set alignment of paragraph format of text object of ft to align paragraph center
			repaginate d
			save as d file name (work & pdfName) file format format PDF
			close d saving no
		on error msg
			close d saving no
			error msg
		end try
	end tell
	do shell script "cp " & quoted form of (work & pdfName) & " " & quoted form of (folderPath & pdfName)
end export

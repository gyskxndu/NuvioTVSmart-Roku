sub Guard_Run()
    try
        execute()
    catch e
        text = Guard_Text(e)
        print "TASK ERROR "; m.top.subtype(); " "; text
        Dbg_Log("task crash " + m.top.subtype() + " " + text)
        Guard_Fail(text)
    end try
end sub

function Guard_Text(e as object) as string
    text = Str_Of(e.message)
    if type(e.backtrace) = "roArray" and e.backtrace.Count() > 0
        last = e.backtrace[e.backtrace.Count() - 1]
        if type(last) = "roAssociativeArray"
            file = Str_Of(last.filename).Split("/")
            text = text + " (" + file[file.Count() - 1] + ":" + Str_Any(last.line_number) + ")"
        end if
    end if
    return text
end function

sub init()
    m.top.functionName = "Guard_Run"
end sub

sub Guard_Fail(text as string)
    m.top.added = 0
end sub

sub execute()
    m.top.added = Col_Import(m.top.source)
end sub

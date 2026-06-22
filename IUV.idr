module IUV

-- %access export

-- %include C "iuv_c.h"

-- uptime : IO Double
-- uptime = foreign FFI_C "c_uptime" (IO Double)

%foreign "C:uptime"
uptime : PrimIO Double

export
%foreign "C:c_setTimeout"
c_setTimeout : Int ->  Ptr (PrimIO r) -> PrimIO ()

export
setTimeout : Int -> Ptr (PrimIO r) -> PrimIO ()
setTimeout ms cb = c_setTimeout ms (cb)


{-

c_setTimeout : Int -> Raw (IO r) -> IO ()
c_setTimeout = foreign FFI_C "c_setTimeout" (Int -> Raw (IO r) -> IO ())

setTimeout : Int -> IO r -> IO ()
setTimeout ms cb = c_setTimeout ms (MkRaw cb)

idris_setTimeout_cb : Raw (IO ()) -> IO ()
idris_setTimeout_cb (MkRaw cb) = cb

h : FFI_Export FFI_C "build/IUV.h" []
h = Fun idris_setTimeout_cb "idris_setTimeout_cb" $
    End

-}
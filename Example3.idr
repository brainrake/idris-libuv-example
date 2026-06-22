module Example3

import IUV

import Control.Monad.Trans

interface (Monad m) => MonadCont (m : Type -> Type) where
  callCC : ((a -> m b) -> m a) -> m a

data ContT : Type -> (Type -> Type) -> Type -> Type where
  MkContT : ((a -> m r) -> m r) -> ContT r m a

runContT : ContT r m a -> (a -> m r) -> m r
runContT (MkContT f) k = f k

(Monad m) => Functor (ContT r m) where
  map f m = MkContT (\k => runContT m (\a => k $ f a))

(Monad m) => Applicative (ContT r m) where
  f <*> v = MkContT (\k => runContT f $ (\g => runContT v (\a => (k $ g a))))
  pure a = MkContT (\k => k a)

(Monad m) => Monad (ContT r m) where
  m >>= k = MkContT (\k' => runContT m (\a => runContT (k a) k'))

(Monad m) => MonadCont (ContT r m) where
  callCC f = MkContT $ \k => runContT (f $ \a => MkContT $ \_ => k a) k

MonadTrans (ContT r) where
  lift m = MkContT (\k => m >>= k)


wait : Int -> ContT () IO ()
wait ms =
  MkContT $ \k =>
    setTimeout ms $ k ()


launch : ContT a IO a -> IO a
launch cont =
    runContT cont pure

-- implicit cont_io : IO a -> ContT r IO a
-- cont_io = lift


main : IO ()
main = do
  for_ [1..10000] $ \n => launch $ wait 100
  a <- launch $ do
      wait 100
      pure 123
      pure ()
  putStrLn (show a)
  pure ()
  launch $ do
    lift $ putStrLn "A begin"
    wait 1000
    lift $ putStrLn "A end"
    -- a <-  launch $ do
    --     wait 100
    --     pure (the Int 500)
    --     pure ()
    -- lift $ putStrLn (show a)
    pure ()
  --putStrLn (show a)
  launch $ do
    lift $ putStrLn $ "B begin"
    for_ [1, 2, 3] $ \n => do
      lift $ putStrLn $ "B wait " ++ show n ++ " begin"
      wait $ 1000 * n
      lift $ putStrLn $ "B wait " ++ show n ++ " end"
    lift $ putStrLn $ "B end"
  --pure ()

h : FFI_Export FFI_C "build/example3.h" []
h = Fun main "idris_main" $ End


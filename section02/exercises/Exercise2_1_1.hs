(∧), (∨) :: Bool -> Bool -> Bool
False ∧ _ = False
True ∧ x = x
False ∨ x = x
True ∨ _ = True

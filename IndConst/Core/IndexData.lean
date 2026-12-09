/-
  IndConst/Core/IndexData.lean
  Pre-balanced IndexTree of all 3,128 canonical ProvisionNodes.
-/
import IndConst.Core.Structure

namespace IndConst

def constitutionIndex : IndexTree :=
  .node "art/334A" .inForce .article
  (.node "art/243-I/cl/2" .inForce .clause
    (.node "art/173/scl/a" .inForce .subClause
      (.node "art/132/cl/1" .inForce .clause
        (.node "art/112/cl/3/scl/ii" .inForce .subClause
          (.node "art/107/cl/5" .inForce .clause
            (.node "art/101/cl/4/proviso/1" .inForce .proviso
              (.node "art/100/cl/1" .inForce .clause
                (.node "art/1/cl/3" .inForce .clause
                  (.node "art/1" .inForce .article
                    (.node "app/II" .inForce .appendix
                      (.node "app/I" .inForce .appendix .leaf .leaf)
                      (.node "app/III" .inForce .appendix .leaf .leaf))
                    (.node "art/1/cl/2" .inForce .clause
                      (.node "art/1/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/1/cl/3/scl/c" .inForce .subClause
                    (.node "art/1/cl/3/scl/b" .inForce .subClause
                      (.node "art/1/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/100" .inForce .article
                      (.node "art/10" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/101/cl/2" .inForce .clause
                  (.node "art/100/cl/4" .inForce .clause
                    (.node "art/100/cl/3" .inForce .clause
                      (.node "art/100/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/101/cl/1" .inForce .clause
                      (.node "art/101" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/101/cl/3/scl/a" .inForce .subClause
                    (.node "art/101/cl/3/proviso/1" .inForce .proviso
                      (.node "art/101/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/101/cl/4" .inForce .clause
                      (.node "art/101/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/104" .inForce .article
                (.node "art/102/cl/1/scl/d" .inForce .subClause
                  (.node "art/102/cl/1/scl/a" .inForce .subClause
                    (.node "art/102/cl/1" .inForce .clause
                      (.node "art/102" .inForce .article .leaf .leaf)
                      (.node "art/102/cl/1/expl/1" .inForce .explanation .leaf .leaf))
                    (.node "art/102/cl/1/scl/c" .inForce .subClause
                      (.node "art/102/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/103" .inForce .article
                    (.node "art/102/cl/2" .inForce .clause
                      (.node "art/102/cl/1/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/103/cl/2" .inForce .clause
                      (.node "art/103/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/106" .inForce .article
                  (.node "art/105/cl/2" .inForce .clause
                    (.node "art/105/cl/1" .inForce .clause
                      (.node "art/105" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/105/cl/4" .inForce .clause
                      (.node "art/105/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/107/cl/2" .inForce .clause
                    (.node "art/107/cl/1" .inForce .clause
                      (.node "art/107" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/107/cl/4" .inForce .clause
                      (.node "art/107/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/110/cl/1/scl/c" .inForce .subClause
              (.node "art/108/cl/5" .inForce .clause
                (.node "art/108/cl/2" .inForce .clause
                  (.node "art/108/cl/1/scl/a" .inForce .subClause
                    (.node "art/108/cl/1" .inForce .clause
                      (.node "art/108" .inForce .article .leaf .leaf)
                      (.node "art/108/cl/1/proviso/1" .inForce .proviso .leaf .leaf))
                    (.node "art/108/cl/1/scl/c" .inForce .subClause
                      (.node "art/108/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/108/cl/4/proviso/1" .inForce .proviso
                    (.node "art/108/cl/4" .inForce .clause
                      (.node "art/108/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/108/cl/4/scl/b" .inForce .subClause
                      (.node "art/108/cl/4/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/109/cl/5" .inForce .clause
                  (.node "art/109/cl/2" .inForce .clause
                    (.node "art/109/cl/1" .inForce .clause
                      (.node "art/109" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/109/cl/4" .inForce .clause
                      (.node "art/109/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/110/cl/1" .inForce .clause
                    (.node "art/110" .inForce .article
                      (.node "art/11" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/110/cl/1/scl/b" .inForce .subClause
                      (.node "art/110/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/112/cl/2" .inForce .clause
                (.node "art/110/cl/3" .inForce .clause
                  (.node "art/110/cl/1/scl/f" .inForce .subClause
                    (.node "art/110/cl/1/scl/e" .inForce .subClause
                      (.node "art/110/cl/1/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/110/cl/2" .inForce .clause
                      (.node "art/110/cl/1/scl/g" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/111/proviso/1" .inForce .proviso
                    (.node "art/111" .inForce .article
                      (.node "art/110/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/112/cl/1" .inForce .clause
                      (.node "art/112" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/112/cl/3/scl/c" .inForce .subClause
                  (.node "art/112/cl/3" .inForce .clause
                    (.node "art/112/cl/2/scl/b" .inForce .subClause
                      (.node "art/112/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/112/cl/3/scl/b" .inForce .subClause
                      (.node "art/112/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/112/cl/3/scl/e" .inForce .subClause
                    (.node "art/112/cl/3/scl/d/item/i" .inForce .item
                      (.node "art/112/cl/3/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/112/cl/3/scl/g" .inForce .subClause
                      (.node "art/112/cl/3/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/123/cl/2/scl/a" .inForce .subClause
            (.node "art/117/cl/1" .inForce .clause
              (.node "art/115" .inForce .article
                (.node "art/114" .inForce .article
                  (.node "art/113/cl/1" .inForce .clause
                    (.node "art/112/cl/3/scl/ii/item/iii" .inForce .item
                      (.node "art/112/cl/3/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.node "art/113" .inForce .article .leaf .leaf))
                    (.node "art/113/cl/3" .inForce .clause
                      (.node "art/113/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/114/cl/1/scl/b" .inForce .subClause
                    (.node "art/114/cl/1/scl/a" .inForce .subClause
                      (.node "art/114/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/114/cl/3" .inForce .clause
                      (.node "art/114/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/116/cl/1" .inForce .clause
                  (.node "art/115/cl/1/scl/b" .inForce .subClause
                    (.node "art/115/cl/1/scl/a" .inForce .subClause
                      (.node "art/115/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/116" .inForce .article
                      (.node "art/115/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/116/cl/1/scl/c" .inForce .subClause
                    (.node "art/116/cl/1/scl/b" .inForce .subClause
                      (.node "art/116/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/117" .inForce .article
                      (.node "art/116/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/120" .inForce .article
                (.node "art/118/cl/1" .inForce .clause
                  (.node "art/117/cl/2" .inForce .clause
                    (.node "art/117/cl/1/scl/f" .inForce .subClause
                      (.node "art/117/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/118" .inForce .article
                      (.node "art/117/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/118/cl/4" .inForce .clause
                    (.node "art/118/cl/3" .inForce .clause
                      (.node "art/118/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/12" .inForce .article
                      (.node "art/119" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/122/cl/1" .inForce .clause
                  (.node "art/120/cl/2" .inForce .clause
                    (.node "art/120/cl/1/proviso/1" .inForce .proviso
                      (.node "art/120/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/122" .inForce .article
                      (.node "art/121" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/123/cl/1" .inForce .clause
                    (.node "art/123" .inForce .article
                      (.node "art/122/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/123/cl/2/expl/1" .inForce .explanation
                      (.node "art/123/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/125/cl/2" .inForce .clause
              (.node "art/124/cl/3/scl/a" .inForce .subClause
                (.node "art/124/cl/2/scl/a" .inForce .subClause
                  (.node "art/124/cl/1" .inForce .clause
                    (.node "art/123/cl/3" .inForce .clause
                      (.node "art/123/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.node "art/124" .inForce .article .leaf .leaf))
                    (.node "art/124/cl/2/proviso/1" .inForce .proviso
                      (.node "art/124/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/124/cl/3" .inForce .clause
                    (.node "art/124/cl/2A" .inForce .clause
                      (.node "art/124/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/124/cl/3/expl/2" .inForce .explanation
                      (.node "art/124/cl/3/expl/1" .inForce .explanation .leaf .leaf)
                      (.leaf))))
                (.node "art/124/cl/7" .inForce .clause
                  (.node "art/124/cl/4" .inForce .clause
                    (.node "art/124/cl/3/scl/c" .inForce .subClause
                      (.node "art/124/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/124/cl/6" .inForce .clause
                      (.node "art/124/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/124C" .judiciallyStruckDown .article
                    (.node "art/124B" .judiciallyStruckDown .article
                      (.node "art/124A" .judiciallyStruckDown .article .leaf .leaf)
                      (.leaf))
                    (.node "art/125/cl/1" .inForce .clause
                      (.node "art/125" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/13/cl/3" .inForce .clause
                (.node "art/128" .inForce .article
                  (.node "art/127" .inForce .article
                    (.node "art/126" .inForce .article
                      (.node "art/125/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/127/cl/2" .inForce .clause
                      (.node "art/127/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/13" .inForce .article
                    (.node "art/129" .inForce .article
                      (.node "art/128/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/13/cl/2" .inForce .clause
                      (.node "art/13/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/131/proviso/1" .inForce .proviso
                  (.node "art/13/cl/4" .inForce .clause
                    (.node "art/13/cl/3/scl/b" .inForce .subClause
                      (.node "art/13/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/131" .inForce .article
                      (.node "art/130" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/131/scl/c" .inForce .subClause
                    (.node "art/131/scl/b" .inForce .subClause
                      (.node "art/131/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/132" .inForce .article
                      (.node "art/131A" .omitted .article .leaf .leaf)
                      (.leaf))))))))
        (.node "art/154/cl/1" .inForce .clause
          (.node "art/145/cl/1/scl/d" .inForce .subClause
            (.node "art/138/cl/1" .inForce .clause
              (.node "art/134/cl/1/scl/b" .inForce .subClause
                (.node "art/133/cl/2" .inForce .clause
                  (.node "art/133/cl/1" .inForce .clause
                    (.node "art/132/cl/3/expl/1" .inForce .explanation
                      (.node "art/132/cl/3" .inForce .clause .leaf .leaf)
                      (.node "art/133" .inForce .article .leaf .leaf))
                    (.node "art/133/cl/1/scl/b" .inForce .subClause
                      (.node "art/133/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/134/cl/1" .inForce .clause
                    (.node "art/134" .inForce .article
                      (.node "art/133/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/134/cl/1/scl/a" .inForce .subClause
                      (.node "art/134/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/135" .inForce .article
                  (.node "art/134A" .inForce .article
                    (.node "art/134/cl/2" .inForce .clause
                      (.node "art/134/cl/1/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/134A/scl/b" .inForce .subClause
                      (.node "art/134A/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/136/cl/2" .inForce .clause
                    (.node "art/136/cl/1" .inForce .clause
                      (.node "art/136" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/138" .inForce .article
                      (.node "art/137" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/142/cl/2" .inForce .clause
                (.node "art/139A/cl/2" .inForce .clause
                  (.node "art/139A" .inForce .article
                    (.node "art/139" .inForce .article
                      (.node "art/138/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/139A/cl/1/proviso/1" .inForce .proviso
                      (.node "art/139A/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/141" .inForce .article
                    (.node "art/140" .inForce .article
                      (.node "art/14" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/142/cl/1" .inForce .clause
                      (.node "art/142" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/145" .inForce .article
                  (.node "art/143/cl/2" .inForce .clause
                    (.node "art/143/cl/1" .inForce .clause
                      (.node "art/143" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/144A" .omitted .article
                      (.node "art/144" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/145/cl/1/scl/b" .inForce .subClause
                    (.node "art/145/cl/1/scl/a" .inForce .subClause
                      (.node "art/145/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/145/cl/1/scl/cc" .inForce .subClause
                      (.node "art/145/cl/1/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))))))
            (.node "art/148/cl/4" .inForce .clause
              (.node "art/146" .inForce .article
                (.node "art/145/cl/1/scl/j" .inForce .subClause
                  (.node "art/145/cl/1/scl/h" .inForce .subClause
                    (.node "art/145/cl/1/scl/f" .inForce .subClause
                      (.node "art/145/cl/1/scl/e" .inForce .subClause .leaf .leaf)
                      (.node "art/145/cl/1/scl/g" .inForce .subClause .leaf .leaf))
                    (.node "art/145/cl/1/scl/i/item/i" .inForce .item
                      (.node "art/145/cl/1/scl/i" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/145/cl/3/proviso/1" .inForce .proviso
                    (.node "art/145/cl/3" .inForce .clause
                      (.node "art/145/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/145/cl/5" .inForce .clause
                      (.node "art/145/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/147" .inForce .article
                  (.node "art/146/cl/2" .inForce .clause
                    (.node "art/146/cl/1/proviso/1" .inForce .proviso
                      (.node "art/146/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/146/cl/3" .inForce .clause
                      (.node "art/146/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/148/cl/2" .inForce .clause
                    (.node "art/148/cl/1" .inForce .clause
                      (.node "art/148" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/148/cl/3/proviso/1" .inForce .proviso
                      (.node "art/148/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/15/cl/6" .inForce .clause
                (.node "art/15/cl/2" .inForce .clause
                  (.node "art/149" .inForce .article
                    (.node "art/148/cl/6" .inForce .clause
                      (.node "art/148/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/15/cl/1" .inForce .clause
                      (.node "art/15" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/15/cl/3" .inForce .clause
                    (.node "art/15/cl/2/scl/b" .inForce .subClause
                      (.node "art/15/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/15/cl/5" .inForce .clause
                      (.node "art/15/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/151/cl/1" .inForce .clause
                  (.node "art/15/cl/6/scl/b" .inForce .subClause
                    (.node "art/15/cl/6/scl/a" .inForce .subClause
                      (.node "art/15/cl/6/expl/1" .inForce .explanation .leaf .leaf)
                      (.leaf))
                    (.node "art/151" .inForce .article
                      (.node "art/150" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/153" .inForce .article
                    (.node "art/152" .inForce .article
                      (.node "art/151/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/154" .inForce .article
                      (.node "art/153/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))))))
          (.node "art/165/cl/3" .inForce .clause
            (.node "art/16/cl/5" .inForce .clause
              (.node "art/158/cl/2" .inForce .clause
                (.node "art/156/cl/2" .inForce .clause
                  (.node "art/155" .inForce .article
                    (.node "art/154/cl/2/scl/a" .inForce .subClause
                      (.node "art/154/cl/2" .inForce .clause .leaf .leaf)
                      (.node "art/154/cl/2/scl/b" .inForce .subClause .leaf .leaf))
                    (.node "art/156/cl/1" .inForce .clause
                      (.node "art/156" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/157" .inForce .article
                    (.node "art/156/cl/3/proviso/1" .inForce .proviso
                      (.node "art/156/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/158/cl/1" .inForce .clause
                      (.node "art/158" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/16/cl/1" .inForce .clause
                  (.node "art/158/cl/4" .inForce .clause
                    (.node "art/158/cl/3A" .inForce .clause
                      (.node "art/158/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/16" .inForce .article
                      (.node "art/159" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/16/cl/4" .inForce .clause
                    (.node "art/16/cl/3" .inForce .clause
                      (.node "art/16/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/16/cl/4B" .inForce .clause
                      (.node "art/16/cl/4A" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/164/cl/1/proviso/1" .inForce .proviso
                (.node "art/163" .inForce .article
                  (.node "art/161" .inForce .article
                    (.node "art/160" .inForce .article
                      (.node "art/16/cl/6" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/162/proviso/1" .inForce .proviso
                      (.node "art/162" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/163/cl/3" .inForce .clause
                    (.node "art/163/cl/2" .inForce .clause
                      (.node "art/163/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/164/cl/1" .inForce .clause
                      (.node "art/164" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/164/cl/3" .inForce .clause
                  (.node "art/164/cl/1A/proviso/2" .inForce .proviso
                    (.node "art/164/cl/1A/proviso/1" .inForce .proviso
                      (.node "art/164/cl/1A" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/164/cl/2" .inForce .clause
                      (.node "art/164/cl/1B" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/165" .inForce .article
                    (.node "art/164/cl/5" .inForce .clause
                      (.node "art/164/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/165/cl/2" .inForce .clause
                      (.node "art/165/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/170/cl/3/item/i" .inForce .item
              (.node "art/168/cl/2" .inForce .clause
                (.node "art/167/scl/b" .inForce .subClause
                  (.node "art/166/cl/3" .inForce .clause
                    (.node "art/166/cl/1" .inForce .clause
                      (.node "art/166" .inForce .article .leaf .leaf)
                      (.node "art/166/cl/2" .inForce .clause .leaf .leaf))
                    (.node "art/167/scl/a" .inForce .subClause
                      (.node "art/167" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/168/cl/1" .inForce .clause
                    (.node "art/168" .inForce .article
                      (.node "art/167/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/168/cl/1/scl/b" .inForce .subClause
                      (.node "art/168/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/170" .inForce .article
                  (.node "art/169/cl/2" .inForce .clause
                    (.node "art/169/cl/1" .inForce .clause
                      (.node "art/169" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/17" .inForce .article
                      (.node "art/169/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/170/cl/2/expl/1" .inForce .explanation
                    (.node "art/170/cl/2" .inForce .clause
                      (.node "art/170/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/170/cl/3" .inForce .clause
                      (.node "art/170/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))))
              (.node "art/171/cl/3/scl/c" .inForce .subClause
                (.node "art/171/cl/1" .inForce .clause
                  (.node "art/170/cl/3/proviso/2" .inForce .proviso
                    (.node "art/170/cl/3/proviso/1" .inForce .proviso
                      (.node "art/170/cl/3/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/171" .inForce .article
                      (.node "art/170/cl/3/proviso/3" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/171/cl/3" .inForce .clause
                    (.node "art/171/cl/2" .inForce .clause
                      (.node "art/171/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/171/cl/3/scl/b" .inForce .subClause
                      (.node "art/171/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/171/cl/5" .inForce .clause
                  (.node "art/171/cl/4" .inForce .clause
                    (.node "art/171/cl/3/scl/e" .inForce .subClause
                      (.node "art/171/cl/3/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/171/cl/4/scl/c" .inForce .subClause
                      (.node "art/171/cl/4/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/172/cl/1/proviso/1" .inForce .proviso
                    (.node "art/172/cl/1" .inForce .clause
                      (.node "art/172" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/173" .inForce .article
                      (.node "art/172/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))))))))
      (.node "art/211" .inForce .article
        (.node "art/194/cl/3" .inForce .clause
          (.node "art/187/cl/2" .inForce .clause
            (.node "art/18/cl/3" .inForce .clause
              (.node "art/176/cl/2" .inForce .clause
                (.node "art/174/cl/2/scl/b" .inForce .subClause
                  (.node "art/174/cl/1" .inForce .clause
                    (.node "art/173/scl/c" .inForce .subClause
                      (.node "art/173/scl/b" .inForce .subClause .leaf .leaf)
                      (.node "art/174" .inForce .article .leaf .leaf))
                    (.node "art/174/cl/2/scl/a" .inForce .subClause
                      (.node "art/174/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/175/cl/2" .inForce .clause
                    (.node "art/175/cl/1" .inForce .clause
                      (.node "art/175" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/176/cl/1" .inForce .clause
                      (.node "art/176" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/179/scl/a" .inForce .subClause
                  (.node "art/179" .inForce .article
                    (.node "art/178" .inForce .article
                      (.node "art/177" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/179/proviso/2" .inForce .proviso
                      (.node "art/179/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/18" .inForce .article
                    (.node "art/179/scl/c" .inForce .subClause
                      (.node "art/179/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/18/cl/2" .inForce .clause
                      (.node "art/18/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/183/scl/b" .inForce .subClause
                (.node "art/181/cl/1" .inForce .clause
                  (.node "art/180/cl/1" .inForce .clause
                    (.node "art/180" .inForce .article
                      (.node "art/18/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/181" .inForce .article
                      (.node "art/180/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/183" .inForce .article
                    (.node "art/182" .inForce .article
                      (.node "art/181/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/183/scl/a" .inForce .subClause
                      (.node "art/183/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/185/cl/1" .inForce .clause
                  (.node "art/184/cl/1" .inForce .clause
                    (.node "art/184" .inForce .article
                      (.node "art/183/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/185" .inForce .article
                      (.node "art/184/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/187" .inForce .article
                    (.node "art/186" .inForce .article
                      (.node "art/185/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/187/cl/1/proviso/1" .inForce .proviso
                      (.node "art/187/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/190/cl/1" .inForce .clause
              (.node "art/19/cl/1/scl/d" .inForce .subClause
                (.node "art/189/cl/4" .inForce .clause
                  (.node "art/189/cl/1" .inForce .clause
                    (.node "art/188" .inForce .article
                      (.node "art/187/cl/3" .inForce .clause .leaf .leaf)
                      (.node "art/189" .inForce .article .leaf .leaf))
                    (.node "art/189/cl/3" .inForce .clause
                      (.node "art/189/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/19/cl/1/scl/a" .inForce .subClause
                    (.node "art/19/cl/1" .inForce .clause
                      (.node "art/19" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/19/cl/1/scl/c" .inForce .subClause
                      (.node "art/19/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/19/cl/5" .inForce .clause
                  (.node "art/19/cl/2" .inForce .clause
                    (.node "art/19/cl/1/scl/g" .inForce .subClause
                      (.node "art/19/cl/1/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/19/cl/4" .inForce .clause
                      (.node "art/19/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/19/cl/6/item/i" .inForce .item
                    (.node "art/19/cl/6" .inForce .clause
                      (.node "art/19/cl/5/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/190" .inForce .article
                      (.node "art/19/cl/6/item/ii" .inForce .item .leaf .leaf)
                      (.leaf)))))
              (.node "art/191/cl/1/scl/b" .inForce .subClause
                (.node "art/190/cl/4" .inForce .clause
                  (.node "art/190/cl/3/proviso/1" .inForce .proviso
                    (.node "art/190/cl/3" .inForce .clause
                      (.node "art/190/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/190/cl/3/scl/b" .inForce .subClause
                      (.node "art/190/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/191/cl/1" .inForce .clause
                    (.node "art/191" .inForce .article
                      (.node "art/190/cl/4/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/191/cl/1/scl/a" .inForce .subClause
                      (.node "art/191/cl/1/expl/1" .inForce .explanation .leaf .leaf)
                      (.leaf))))
                (.node "art/192/cl/1" .inForce .clause
                  (.node "art/191/cl/1/scl/e" .inForce .subClause
                    (.node "art/191/cl/1/scl/d" .inForce .subClause
                      (.node "art/191/cl/1/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/192" .inForce .article
                      (.node "art/191/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/194" .inForce .article
                    (.node "art/193" .inForce .article
                      (.node "art/192/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/194/cl/2" .inForce .clause
                      (.node "art/194/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/202/cl/2" .inForce .clause
            (.node "art/199" .inForce .article
              (.node "art/197/cl/1/scl/c" .inForce .subClause
                (.node "art/196/cl/4" .inForce .clause
                  (.node "art/196/cl/1" .inForce .clause
                    (.node "art/195" .inForce .article
                      (.node "art/194/cl/4" .inForce .clause .leaf .leaf)
                      (.node "art/196" .inForce .article .leaf .leaf))
                    (.node "art/196/cl/3" .inForce .clause
                      (.node "art/196/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/197/cl/1" .inForce .clause
                    (.node "art/197" .inForce .article
                      (.node "art/196/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/197/cl/1/scl/b" .inForce .subClause
                      (.node "art/197/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/198" .inForce .article
                  (.node "art/197/cl/2/scl/b" .inForce .subClause
                    (.node "art/197/cl/2/scl/a" .inForce .subClause
                      (.node "art/197/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/197/cl/3" .inForce .clause
                      (.node "art/197/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/198/cl/3" .inForce .clause
                    (.node "art/198/cl/2" .inForce .clause
                      (.node "art/198/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/198/cl/5" .inForce .clause
                      (.node "art/198/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/2" .inForce .article
                (.node "art/199/cl/1/scl/e" .inForce .subClause
                  (.node "art/199/cl/1/scl/b" .inForce .subClause
                    (.node "art/199/cl/1/scl/a" .inForce .subClause
                      (.node "art/199/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/199/cl/1/scl/d" .inForce .subClause
                      (.node "art/199/cl/1/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/199/cl/2" .inForce .clause
                    (.node "art/199/cl/1/scl/g" .inForce .subClause
                      (.node "art/199/cl/1/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/199/cl/4" .inForce .clause
                      (.node "art/199/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/200/proviso/1" .inForce .proviso
                  (.node "art/20/cl/2" .inForce .clause
                    (.node "art/20/cl/1" .inForce .clause
                      (.node "art/20" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/200" .inForce .article
                      (.node "art/20/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/201/proviso/1" .inForce .proviso
                    (.node "art/201" .inForce .article
                      (.node "art/200/proviso/2" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/202/cl/1" .inForce .clause
                      (.node "art/202" .inForce .article .leaf .leaf)
                      (.leaf))))))
            (.node "art/206" .inForce .article
              (.node "art/203/cl/3" .inForce .clause
                (.node "art/202/cl/3/scl/d" .inForce .subClause
                  (.node "art/202/cl/3/scl/a" .inForce .subClause
                    (.node "art/202/cl/2/scl/b" .inForce .subClause
                      (.node "art/202/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.node "art/202/cl/3" .inForce .clause .leaf .leaf))
                    (.node "art/202/cl/3/scl/c" .inForce .subClause
                      (.node "art/202/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/203" .inForce .article
                    (.node "art/202/cl/3/scl/f" .inForce .subClause
                      (.node "art/202/cl/3/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/203/cl/2" .inForce .clause
                      (.node "art/203/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/204/cl/3" .inForce .clause
                  (.node "art/204/cl/1/scl/a" .inForce .subClause
                    (.node "art/204/cl/1" .inForce .clause
                      (.node "art/204" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/204/cl/2" .inForce .clause
                      (.node "art/204/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/205/cl/1/scl/a" .inForce .subClause
                    (.node "art/205/cl/1" .inForce .clause
                      (.node "art/205" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/205/cl/2" .inForce .clause
                      (.node "art/205/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/208" .inForce .article
                (.node "art/207" .inForce .article
                  (.node "art/206/cl/1/scl/b" .inForce .subClause
                    (.node "art/206/cl/1/scl/a" .inForce .subClause
                      (.node "art/206/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/206/cl/2" .inForce .clause
                      (.node "art/206/cl/1/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/207/cl/1/scl/f" .inForce .subClause
                    (.node "art/207/cl/1/proviso/1" .inForce .proviso
                      (.node "art/207/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/207/cl/3" .inForce .clause
                      (.node "art/207/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/210" .inForce .article
                  (.node "art/208/cl/3" .inForce .clause
                    (.node "art/208/cl/2" .inForce .clause
                      (.node "art/208/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/21" .inForce .article
                      (.node "art/209" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/210/cl/2" .inForce .clause
                    (.node "art/210/cl/1/proviso/1" .inForce .proviso
                      (.node "art/210/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/210/cl/2/proviso/2" .inForce .proviso
                      (.node "art/210/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))))))
        (.node "art/230" .inForce .article
          (.node "art/22/cl/7/scl/c" .inForce .subClause
            (.node "art/217/cl/2" .inForce .clause
              (.node "art/213/cl/2/scl/b" .inForce .subClause
                (.node "art/213/cl/1/scl/a" .inForce .subClause
                  (.node "art/213" .inForce .article
                    (.node "art/212/cl/1" .inForce .clause
                      (.node "art/212" .inForce .article .leaf .leaf)
                      (.node "art/212/cl/2" .inForce .clause .leaf .leaf))
                    (.node "art/213/cl/1/proviso/1" .inForce .proviso
                      (.node "art/213/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/213/cl/2" .inForce .clause
                    (.node "art/213/cl/1/scl/c" .inForce .subClause
                      (.node "art/213/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/213/cl/2/scl/a" .inForce .subClause
                      (.node "art/213/cl/2/expl/1" .inForce .explanation .leaf .leaf)
                      (.leaf))))
                (.node "art/217" .inForce .article
                  (.node "art/214" .inForce .article
                    (.node "art/213/cl/3/proviso/1" .inForce .proviso
                      (.node "art/213/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/216" .inForce .article
                      (.node "art/215" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/217/cl/1/scl/a" .inForce .subClause
                    (.node "art/217/cl/1/proviso/1" .inForce .proviso
                      (.node "art/217/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/217/cl/1/scl/c" .inForce .subClause
                      (.node "art/217/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/22/cl/3" .inForce .clause
                (.node "art/218" .inForce .article
                  (.node "art/217/cl/2/scl/aa" .inForce .subClause
                    (.node "art/217/cl/2/scl/a" .inForce .subClause
                      (.node "art/217/cl/2/expl/1" .inForce .explanation .leaf .leaf)
                      (.leaf))
                    (.node "art/217/cl/3" .inForce .clause
                      (.node "art/217/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/22" .inForce .article
                    (.node "art/21A" .inForce .article
                      (.node "art/219" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/22/cl/2" .inForce .clause
                      (.node "art/22/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/22/cl/4/scl/b" .inForce .subClause
                  (.node "art/22/cl/4" .notYetCommenced .clause
                    (.node "art/22/cl/3/scl/b" .inForce .subClause
                      (.node "art/22/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/22/cl/4/scl/a" .inForce .subClause
                      (.node "art/22/cl/4/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/22/cl/7" .inForce .clause
                    (.node "art/22/cl/6" .inForce .clause
                      (.node "art/22/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/22/cl/7/scl/b" .inForce .subClause
                      (.node "art/22/cl/7/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))))
            (.node "art/226/cl/4" .inForce .clause
              (.node "art/224/cl/2" .inForce .clause
                (.node "art/222" .inForce .article
                  (.node "art/221/cl/1" .inForce .clause
                    (.node "art/220/expl/1" .inForce .explanation
                      (.node "art/220" .inForce .article .leaf .leaf)
                      (.node "art/221" .inForce .article .leaf .leaf))
                    (.node "art/221/cl/2/proviso/1" .inForce .proviso
                      (.node "art/221/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/223" .inForce .article
                    (.node "art/222/cl/2" .inForce .clause
                      (.node "art/222/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/224/cl/1" .inForce .clause
                      (.node "art/224" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/226" .inForce .article
                  (.node "art/224A/proviso/1" .inForce .proviso
                    (.node "art/224A" .inForce .article
                      (.node "art/224/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/225/proviso/1" .inForce .proviso
                      (.node "art/225" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/226/cl/3" .inForce .clause
                    (.node "art/226/cl/2" .inForce .clause
                      (.node "art/226/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/226/cl/3/scl/b" .inForce .subClause
                      (.node "art/226/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/228/scl/a" .inForce .subClause
                (.node "art/227/cl/2/scl/b" .inForce .subClause
                  (.node "art/227/cl/1" .inForce .clause
                    (.node "art/227" .inForce .article
                      (.node "art/226A" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/227/cl/2/scl/a" .inForce .subClause
                      (.node "art/227/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/227/cl/3/proviso/1" .inForce .proviso
                    (.node "art/227/cl/3" .inForce .clause
                      (.node "art/227/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/228" .inForce .article
                      (.node "art/227/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/229/cl/2" .inForce .clause
                  (.node "art/229" .inForce .article
                    (.node "art/228A" .omitted .article
                      (.node "art/228/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/229/cl/1/proviso/1" .inForce .proviso
                      (.node "art/229/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/23" .inForce .article
                    (.node "art/229/cl/3" .inForce .clause
                      (.node "art/229/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/23/cl/2" .inForce .clause
                      (.node "art/23/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/239AA/cl/3/scl/c" .inForce .subClause
            (.node "art/236/scl/b" .inForce .subClause
              (.node "art/233/cl/1" .inForce .clause
                (.node "art/231/cl/2" .inForce .clause
                  (.node "art/230/cl/2/scl/b" .inForce .subClause
                    (.node "art/230/cl/2" .inForce .clause
                      (.node "art/230/cl/1" .inForce .clause .leaf .leaf)
                      (.node "art/230/cl/2/scl/a" .inForce .subClause .leaf .leaf))
                    (.node "art/231/cl/1" .inForce .clause
                      (.node "art/231" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/231/cl/2/scl/c" .inForce .subClause
                    (.node "art/231/cl/2/scl/b" .inForce .subClause
                      (.node "art/231/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/233" .inForce .article
                      (.node "art/232" .omitted .article .leaf .leaf)
                      (.leaf))))
                (.node "art/233A/scl/ii" .inForce .subClause
                  (.node "art/233A/scl/a" .inForce .subClause
                    (.node "art/233A" .inForce .article
                      (.node "art/233/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/233A/scl/b" .inForce .subClause
                      (.node "art/233A/scl/a/item/i" .inForce .item .leaf .leaf)
                      (.leaf)))
                  (.node "art/235" .inForce .article
                    (.node "art/234" .inForce .article
                      (.node "art/233A/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/236/scl/a" .inForce .subClause
                      (.node "art/236" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/239AA/cl/1" .inForce .clause
                (.node "art/239A" .inForce .article
                  (.node "art/239" .inForce .article
                    (.node "art/238" .repealed .article
                      (.node "art/237" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/239/cl/2" .inForce .clause
                      (.node "art/239/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/239A/cl/1/scl/b" .inForce .subClause
                    (.node "art/239A/cl/1/scl/a" .inForce .subClause
                      (.node "art/239A/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/239AA" .inForce .article
                      (.node "art/239A/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/239AA/cl/2/scl/c" .inForce .subClause
                  (.node "art/239AA/cl/2/scl/ba" .inForce .subClause
                    (.node "art/239AA/cl/2/scl/b" .inForce .subClause
                      (.node "art/239AA/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/239AA/cl/2/scl/bc" .inForce .subClause
                      (.node "art/239AA/cl/2/scl/bb" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/239AA/cl/3/proviso/2" .inForce .proviso
                    (.node "art/239AA/cl/3/proviso/1" .inForce .proviso
                      (.node "art/239AA/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/239AA/cl/3/scl/b" .inForce .subClause
                      (.node "art/239AA/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))))
            (.node "art/240/cl/1/scl/a" .inForce .subClause
              (.node "art/239B/cl/1" .inForce .clause
                (.node "art/239AA/cl/7/scl/b" .inForce .subClause
                  (.node "art/239AA/cl/6" .inForce .clause
                    (.node "art/239AA/cl/4/proviso/1" .inForce .proviso
                      (.node "art/239AA/cl/4" .inForce .clause .leaf .leaf)
                      (.node "art/239AA/cl/5" .inForce .clause .leaf .leaf))
                    (.node "art/239AA/cl/7/scl/a" .inForce .subClause
                      (.node "art/239AA/cl/7" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/239AB/scl/a" .inForce .subClause
                    (.node "art/239AB" .inForce .article
                      (.node "art/239AA/cl/8" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/239B" .inForce .article
                      (.node "art/239AB/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/239B/cl/3" .inForce .clause
                  (.node "art/239B/cl/2" .inForce .clause
                    (.node "art/239B/cl/1/proviso/2" .inForce .proviso
                      (.node "art/239B/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/239B/cl/2/scl/b" .inForce .subClause
                      (.node "art/239B/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/240/cl/1" .inForce .clause
                    (.node "art/240" .inForce .article
                      (.node "art/24" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/240/cl/1/proviso/2" .inForce .proviso
                      (.node "art/240/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))))
              (.node "art/241/cl/4" .inForce .clause
                (.node "art/240/cl/1/scl/g" .inForce .subClause
                  (.node "art/240/cl/1/scl/d" .inForce .subClause
                    (.node "art/240/cl/1/scl/c" .inForce .subClause
                      (.node "art/240/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/240/cl/1/scl/f" .inForce .subClause
                      (.node "art/240/cl/1/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/241/cl/1" .inForce .clause
                    (.node "art/241" .inForce .article
                      (.node "art/240/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/241/cl/3" .inForce .clause
                      (.node "art/241/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/243-I/cl/1/scl/a/item/i" .inForce .item
                  (.node "art/243-I" .inForce .article
                    (.node "art/243" .inForce .article
                      (.node "art/242" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/243-I/cl/1/scl/a" .inForce .subClause
                      (.node "art/243-I/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243-I/cl/1/scl/ii" .inForce .subClause
                    (.node "art/243-I/cl/1/scl/c" .inForce .subClause
                      (.node "art/243-I/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243-I/cl/1/scl/ii/item/iii" .inForce .item
                      (.node "art/243-I/cl/1/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))))))))))
    (.node "art/269/cl/1/expl/1" .inForce .explanation
      (.node "art/243ZD/cl/3/scl/a/item/i" .inForce .item
        (.node "art/243Q" .inForce .article
          (.node "art/243E/cl/3/proviso/1" .inForce .proviso
            (.node "art/243C/cl/3/scl/d" .inForce .subClause
              (.node "art/243A" .inForce .article
                (.node "art/243/scl/b" .inForce .subClause
                  (.node "art/243-O/scl/a" .inForce .subClause
                    (.node "art/243-I/cl/4" .inForce .clause
                      (.node "art/243-I/cl/3" .inForce .clause .leaf .leaf)
                      (.node "art/243-O" .inForce .article .leaf .leaf))
                    (.node "art/243/scl/a" .inForce .subClause
                      (.node "art/243-O/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243/scl/e" .inForce .subClause
                    (.node "art/243/scl/d" .inForce .subClause
                      (.node "art/243/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243/scl/g" .inForce .subClause
                      (.node "art/243/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/243C/cl/1/proviso/1" .inForce .proviso
                  (.node "art/243B/cl/2" .inForce .clause
                    (.node "art/243B/cl/1" .inForce .clause
                      (.node "art/243B" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/243C/cl/1" .inForce .clause
                      (.node "art/243C" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/243C/cl/3/scl/a" .inForce .subClause
                    (.node "art/243C/cl/3" .inForce .clause
                      (.node "art/243C/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243C/cl/3/scl/c" .inForce .subClause
                      (.node "art/243C/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/243D/cl/2" .inForce .clause
                (.node "art/243C/cl/5/scl/a" .inForce .subClause
                  (.node "art/243C/cl/3/scl/ii/item/ii" .inForce .item
                    (.node "art/243C/cl/3/scl/ii" .inForce .subClause
                      (.node "art/243C/cl/3/scl/d/item/i" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/243C/cl/5" .inForce .clause
                      (.node "art/243C/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243D/cl/1" .inForce .clause
                    (.node "art/243D" .inForce .article
                      (.node "art/243C/cl/5/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243D/cl/1/scl/b" .inForce .subClause
                      (.node "art/243D/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/243D/cl/5" .inForce .clause
                  (.node "art/243D/cl/4/proviso/1" .inForce .proviso
                    (.node "art/243D/cl/4" .inForce .clause
                      (.node "art/243D/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243D/cl/4/proviso/3" .inForce .proviso
                      (.node "art/243D/cl/4/proviso/2" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/243E/cl/1" .inForce .clause
                    (.node "art/243E" .inForce .article
                      (.node "art/243D/cl/6" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243E/cl/3" .inForce .clause
                      (.node "art/243E/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/243L" .inForce .article
              (.node "art/243H" .inForce .article
                (.node "art/243F/cl/1/scl/a" .inForce .subClause
                  (.node "art/243F" .inForce .article
                    (.node "art/243E/cl/3/scl/b" .inForce .subClause
                      (.node "art/243E/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.node "art/243E/cl/4" .inForce .clause .leaf .leaf))
                    (.node "art/243F/cl/1/proviso/1" .inForce .proviso
                      (.node "art/243F/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243G" .inForce .article
                    (.node "art/243F/cl/2" .inForce .clause
                      (.node "art/243F/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243G/scl/b" .inForce .subClause
                      (.node "art/243G/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/243K" .inForce .article
                  (.node "art/243H/scl/c" .inForce .subClause
                    (.node "art/243H/scl/b" .inForce .subClause
                      (.node "art/243H/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243J" .inForce .article
                      (.node "art/243H/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243K/cl/2/proviso/1" .inForce .proviso
                    (.node "art/243K/cl/2" .inForce .clause
                      (.node "art/243K/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243K/cl/4" .inForce .clause
                      (.node "art/243K/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/243M/cl/4/scl/a" .inForce .subClause
                (.node "art/243M/cl/2/scl/b" .inForce .subClause
                  (.node "art/243M/cl/1" .inForce .clause
                    (.node "art/243M" .inForce .article
                      (.node "art/243L/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/243M/cl/2/scl/a" .inForce .subClause
                      (.node "art/243M/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243M/cl/3/scl/b" .inForce .subClause
                    (.node "art/243M/cl/3/scl/a" .inForce .subClause
                      (.node "art/243M/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243M/cl/4" .inForce .clause
                      (.node "art/243M/cl/3A" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/243P/scl/b" .inForce .subClause
                  (.node "art/243N/proviso/1" .inForce .proviso
                    (.node "art/243N" .inForce .article
                      (.node "art/243M/cl/4/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243P/scl/a" .inForce .subClause
                      (.node "art/243P" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/243P/scl/e" .inForce .subClause
                    (.node "art/243P/scl/d" .inForce .subClause
                      (.node "art/243P/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243P/scl/g" .inForce .subClause
                      (.node "art/243P/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/243V/cl/1/scl/a" .inForce .subClause
            (.node "art/243S/cl/3" .inForce .clause
              (.node "art/243R/cl/2/scl/b" .inForce .subClause
                (.node "art/243R" .inForce .article
                  (.node "art/243Q/cl/1/scl/b" .inForce .subClause
                    (.node "art/243Q/cl/1/proviso/1" .inForce .proviso
                      (.node "art/243Q/cl/1" .inForce .clause .leaf .leaf)
                      (.node "art/243Q/cl/1/scl/a" .inForce .subClause .leaf .leaf))
                    (.node "art/243Q/cl/2" .inForce .clause
                      (.node "art/243Q/cl/1/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243R/cl/2/proviso/1" .inForce .proviso
                    (.node "art/243R/cl/2" .inForce .clause
                      (.node "art/243R/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243R/cl/2/scl/a/item/i" .inForce .item
                      (.node "art/243R/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/243R/cl/2/scl/iv/item/iv" .inForce .item
                  (.node "art/243R/cl/2/scl/ii/item/iii" .inForce .item
                    (.node "art/243R/cl/2/scl/ii/item/ii" .inForce .item
                      (.node "art/243R/cl/2/scl/ii" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243R/cl/2/scl/iv/item/i" .inForce .item
                      (.node "art/243R/cl/2/scl/iv" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243S/cl/2" .inForce .clause
                    (.node "art/243S/cl/1" .inForce .clause
                      (.node "art/243S" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/243S/cl/2/scl/b" .inForce .subClause
                      (.node "art/243S/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/243U" .inForce .article
                (.node "art/243T/cl/1" .inForce .clause
                  (.node "art/243S/cl/4/scl/b" .inForce .subClause
                    (.node "art/243S/cl/4/scl/a" .inForce .subClause
                      (.node "art/243S/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243T" .inForce .article
                      (.node "art/243S/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243T/cl/4" .inForce .clause
                    (.node "art/243T/cl/3" .inForce .clause
                      (.node "art/243T/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243T/cl/6" .inForce .clause
                      (.node "art/243T/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/243U/cl/3/scl/a" .inForce .subClause
                  (.node "art/243U/cl/2" .inForce .clause
                    (.node "art/243U/cl/1/proviso/1" .inForce .proviso
                      (.node "art/243U/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243U/cl/3/proviso/1" .inForce .proviso
                      (.node "art/243U/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243V" .inForce .article
                    (.node "art/243U/cl/4" .inForce .clause
                      (.node "art/243U/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243V/cl/1/proviso/1" .inForce .proviso
                      (.node "art/243V/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/243Z-I" .inForce .article
              (.node "art/243X/scl/d" .inForce .subClause
                (.node "art/243W/scl/ii" .inForce .subClause
                  (.node "art/243W/scl/a" .inForce .subClause
                    (.node "art/243V/cl/2" .inForce .clause
                      (.node "art/243V/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.node "art/243W" .inForce .article .leaf .leaf))
                    (.node "art/243W/scl/b" .inForce .subClause
                      (.node "art/243W/scl/a/item/i" .inForce .item .leaf .leaf)
                      (.leaf)))
                  (.node "art/243X/scl/a" .inForce .subClause
                    (.node "art/243X" .inForce .article
                      (.node "art/243W/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/243X/scl/c" .inForce .subClause
                      (.node "art/243X/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/243Y/cl/1/scl/c" .inForce .subClause
                  (.node "art/243Y/cl/1/scl/a" .inForce .subClause
                    (.node "art/243Y/cl/1" .inForce .clause
                      (.node "art/243Y" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/243Y/cl/1/scl/b" .inForce .subClause
                      (.node "art/243Y/cl/1/scl/a/item/i" .inForce .item .leaf .leaf)
                      (.leaf)))
                  (.node "art/243Y/cl/1/scl/ii/item/iii" .inForce .item
                    (.node "art/243Y/cl/1/scl/ii/item/ii" .inForce .item
                      (.node "art/243Y/cl/1/scl/ii" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243Z" .inForce .article
                      (.node "art/243Y/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/243ZC/cl/2" .inForce .clause
                (.node "art/243ZA/cl/1" .inForce .clause
                  (.node "art/243Z-O/cl/2" .inForce .clause
                    (.node "art/243Z-O/cl/1" .inForce .clause
                      (.node "art/243Z-O" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZA" .inForce .article
                      (.node "art/243Z-O/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZB/proviso/1" .inForce .proviso
                    (.node "art/243ZB" .inForce .article
                      (.node "art/243ZA/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZC/cl/1" .inForce .clause
                      (.node "art/243ZC" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/243ZD/cl/2/scl/a" .inForce .subClause
                  (.node "art/243ZD/cl/1" .inForce .clause
                    (.node "art/243ZD" .inForce .article
                      (.node "art/243ZC/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZD/cl/2/proviso/1" .inForce .proviso
                      (.node "art/243ZD/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZD/cl/2/scl/d" .inForce .subClause
                    (.node "art/243ZD/cl/2/scl/c" .inForce .subClause
                      (.node "art/243ZD/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZD/cl/3/scl/a" .inForce .subClause
                      (.node "art/243ZD/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))))))))
        (.node "art/244A/cl/2/scl/b" .inForce .subClause
          (.node "art/243ZK/cl/1" .inForce .clause
            (.node "art/243ZF/proviso/1" .inForce .proviso
              (.node "art/243ZE/cl/2/scl/e" .inForce .subClause
                (.node "art/243ZE/cl/2" .inForce .clause
                  (.node "art/243ZD/cl/4" .inForce .clause
                    (.node "art/243ZD/cl/3/scl/ii" .inForce .subClause
                      (.node "art/243ZD/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.node "art/243ZD/cl/3/scl/ii/item/ii" .inForce .item .leaf .leaf))
                    (.node "art/243ZE/cl/1" .inForce .clause
                      (.node "art/243ZE" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZE/cl/2/scl/b" .inForce .subClause
                    (.node "art/243ZE/cl/2/scl/a" .inForce .subClause
                      (.node "art/243ZE/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZE/cl/2/scl/d" .inForce .subClause
                      (.node "art/243ZE/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/243ZE/cl/3/scl/ii/item/ii" .inForce .item
                  (.node "art/243ZE/cl/3/scl/a/item/i" .inForce .item
                    (.node "art/243ZE/cl/3/scl/a" .inForce .subClause
                      (.node "art/243ZE/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZE/cl/3/scl/ii" .inForce .subClause
                      (.node "art/243ZE/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZE/cl/3/scl/iv/item/iv" .inForce .item
                    (.node "art/243ZE/cl/3/scl/iv" .inForce .subClause
                      (.node "art/243ZE/cl/3/scl/ii/item/iii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZF" .inForce .article
                      (.node "art/243ZE/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/243ZH/scl/h" .inForce .subClause
                (.node "art/243ZH/scl/b" .inForce .subClause
                  (.node "art/243ZG/scl/b" .inForce .subClause
                    (.node "art/243ZG/scl/a" .inForce .subClause
                      (.node "art/243ZG" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZH/scl/a" .inForce .subClause
                      (.node "art/243ZH" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZH/scl/e" .inForce .subClause
                    (.node "art/243ZH/scl/d" .inForce .subClause
                      (.node "art/243ZH/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZH/scl/g" .inForce .subClause
                      (.node "art/243ZH/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/243ZJ/cl/2/proviso/1" .inForce .proviso
                  (.node "art/243ZJ/cl/1/proviso/1" .inForce .proviso
                    (.node "art/243ZJ/cl/1" .inForce .clause
                      (.node "art/243ZJ" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZJ/cl/2" .inForce .clause
                      (.node "art/243ZJ/cl/1/proviso/2" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZJ/cl/3/proviso/2" .inForce .proviso
                    (.node "art/243ZJ/cl/3/proviso/1" .inForce .proviso
                      (.node "art/243ZJ/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZK" .inForce .article
                      (.node "art/243ZJ/cl/3/proviso/3" .inForce .proviso .leaf .leaf)
                      (.leaf))))))
            (.node "art/243ZP/scl/d" .inForce .subClause
              (.node "art/243ZM" .inForce .article
                (.node "art/243ZL/cl/1/proviso/3" .inForce .proviso
                  (.node "art/243ZL/cl/1" .inForce .clause
                    (.node "art/243ZK/cl/2/proviso/1" .inForce .proviso
                      (.node "art/243ZK/cl/2" .inForce .clause .leaf .leaf)
                      (.node "art/243ZL" .inForce .article .leaf .leaf))
                    (.node "art/243ZL/cl/1/proviso/2" .inForce .proviso
                      (.node "art/243ZL/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZL/cl/1/scl/v/item/v" .inForce .item
                    (.node "art/243ZL/cl/1/scl/v" .inForce .subClause
                      (.node "art/243ZL/cl/1/proviso/4" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZL/cl/3" .inForce .clause
                      (.node "art/243ZL/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/243ZM/cl/5" .inForce .clause
                  (.node "art/243ZM/cl/3" .inForce .clause
                    (.node "art/243ZM/cl/2" .inForce .clause
                      (.node "art/243ZM/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZM/cl/4" .inForce .clause
                      (.node "art/243ZM/cl/3/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZP/scl/a" .inForce .subClause
                    (.node "art/243ZP" .inForce .article
                      (.node "art/243ZN" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZP/scl/c" .inForce .subClause
                      (.node "art/243ZP/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/243ZS" .inForce .article
                (.node "art/243ZQ/cl/2/scl/a" .inForce .subClause
                  (.node "art/243ZQ" .inForce .article
                    (.node "art/243ZP/scl/f" .inForce .subClause
                      (.node "art/243ZP/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZQ/cl/2" .inForce .clause
                      (.node "art/243ZQ/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/243ZQ/cl/2/scl/d" .inForce .subClause
                    (.node "art/243ZQ/cl/2/scl/c" .inForce .subClause
                      (.node "art/243ZQ/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/243ZR" .inForce .article
                      (.node "art/243ZQ/cl/2/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/244A" .inForce .article
                  (.node "art/244" .inForce .article
                    (.node "art/243ZT" .inForce .article
                      (.node "art/243ZS/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/244/cl/2" .inForce .clause
                      (.node "art/244/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/244A/cl/1/scl/b" .inForce .subClause
                    (.node "art/244A/cl/1/scl/a" .inForce .subClause
                      (.node "art/244A/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/244A/cl/2/scl/a" .inForce .subClause
                      (.node "art/244A/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/255/scl/c" .inForce .subClause
            (.node "art/249/cl/2/proviso/1" .inForce .proviso
              (.node "art/246/cl/4" .inForce .clause
                (.node "art/245/cl/1" .inForce .clause
                  (.node "art/244A/cl/3" .inForce .clause
                    (.node "art/244A/cl/2/scl/d" .inForce .subClause
                      (.node "art/244A/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.node "art/244A/cl/2/scl/e" .inForce .subClause .leaf .leaf))
                    (.node "art/245" .inForce .article
                      (.node "art/244A/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/246/cl/1" .inForce .clause
                    (.node "art/246" .inForce .article
                      (.node "art/245/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/246/cl/3" .inForce .clause
                      (.node "art/246/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/248" .inForce .article
                  (.node "art/246A/cl/2" .inForce .clause
                    (.node "art/246A/cl/1" .inForce .clause
                      (.node "art/246A" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/247" .inForce .article
                      (.node "art/246A/cl/2/expl/1" .inForce .explanation .leaf .leaf)
                      (.leaf)))
                  (.node "art/249" .inForce .article
                    (.node "art/248/cl/2" .inForce .clause
                      (.node "art/248/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/249/cl/2" .inForce .clause
                      (.node "art/249/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/251" .inForce .article
                (.node "art/25/cl/2/expl/2" .inForce .explanation
                  (.node "art/25/cl/1" .inForce .clause
                    (.node "art/25" .inForce .article
                      (.node "art/249/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/25/cl/2/expl/1" .inForce .explanation
                      (.node "art/25/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/250" .inForce .article
                    (.node "art/25/cl/2/scl/b" .inForce .subClause
                      (.node "art/25/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/250/cl/2" .inForce .clause
                      (.node "art/250/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/254/cl/1" .inForce .clause
                  (.node "art/252/cl/2" .inForce .clause
                    (.node "art/252/cl/1" .inForce .clause
                      (.node "art/252" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/254" .inForce .article
                      (.node "art/253" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/255" .inForce .article
                    (.node "art/254/cl/2/proviso/1" .inForce .proviso
                      (.node "art/254/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/255/scl/b" .inForce .subClause
                      (.node "art/255/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))))
            (.node "art/262" .inForce .article
              (.node "art/258A" .inForce .article
                (.node "art/257/cl/4" .inForce .clause
                  (.node "art/257/cl/2" .inForce .clause
                    (.node "art/257" .inForce .article
                      (.node "art/256" .inForce .article .leaf .leaf)
                      (.node "art/257/cl/1" .inForce .clause .leaf .leaf))
                    (.node "art/257/cl/3" .inForce .clause
                      (.node "art/257/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/258/cl/1" .inForce .clause
                    (.node "art/258" .inForce .article
                      (.node "art/257A" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/258/cl/3" .inForce .clause
                      (.node "art/258/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/26/scl/d" .inForce .subClause
                  (.node "art/26/scl/a" .inForce .subClause
                    (.node "art/26" .inForce .article
                      (.node "art/259" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/26/scl/c" .inForce .subClause
                      (.node "art/26/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/261/cl/1" .inForce .clause
                    (.node "art/261" .inForce .article
                      (.node "art/260" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/261/cl/3" .inForce .clause
                      (.node "art/261/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/266/cl/3" .inForce .clause
                (.node "art/263/scl/c" .inForce .subClause
                  (.node "art/263" .inForce .article
                    (.node "art/262/cl/2" .inForce .clause
                      (.node "art/262/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/263/scl/b" .inForce .subClause
                      (.node "art/263/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/266" .inForce .article
                    (.node "art/265" .inForce .article
                      (.node "art/264" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/266/cl/2" .inForce .clause
                      (.node "art/266/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/268/cl/1/scl/a" .inForce .subClause
                  (.node "art/267/cl/2" .inForce .clause
                    (.node "art/267/cl/1" .inForce .clause
                      (.node "art/267" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/268/cl/1" .inForce .clause
                      (.node "art/268" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/268A" .omitted .article
                    (.node "art/268/cl/2" .inForce .clause
                      (.node "art/268/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/269/cl/1" .inForce .clause
                      (.node "art/269" .inForce .article .leaf .leaf)
                      (.leaf)))))))))
      (.node "art/31" .omitted .article
        (.node "art/282" .inForce .article
          (.node "art/279" .inForce .article
            (.node "art/273/cl/2" .inForce .clause
              (.node "art/270" .inForce .article
                (.node "art/269A/cl/1/expl/1" .inForce .explanation
                  (.node "art/269/cl/3" .inForce .clause
                    (.node "art/269/cl/1/scl/b" .inForce .subClause
                      (.node "art/269/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.node "art/269/cl/2" .inForce .clause .leaf .leaf))
                    (.node "art/269A/cl/1" .inForce .clause
                      (.node "art/269A" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/269A/cl/4" .inForce .clause
                    (.node "art/269A/cl/3" .inForce .clause
                      (.node "art/269A/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/27" .inForce .article
                      (.node "art/269A/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/270/cl/3/item/i" .inForce .item
                  (.node "art/270/cl/1B" .inForce .clause
                    (.node "art/270/cl/1A" .inForce .clause
                      (.node "art/270/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/270/cl/3" .inForce .clause
                      (.node "art/270/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/272" .omitted .article
                    (.node "art/271" .inForce .article
                      (.node "art/270/cl/3/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/273/cl/1" .inForce .clause
                      (.node "art/273" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/275/cl/1/scl/b" .inForce .subClause
                (.node "art/274/cl/2/scl/b" .inForce .subClause
                  (.node "art/274/cl/1" .inForce .clause
                    (.node "art/274" .inForce .article
                      (.node "art/273/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/274/cl/2/scl/a" .inForce .subClause
                      (.node "art/274/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/275/cl/1/proviso/1" .inForce .proviso
                    (.node "art/275/cl/1" .inForce .clause
                      (.node "art/275" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/275/cl/1/scl/a" .inForce .subClause
                      (.node "art/275/cl/1/proviso/2" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/276" .inForce .article
                  (.node "art/275/cl/1A/item/ii" .inForce .item
                    (.node "art/275/cl/1A/item/i" .inForce .item
                      (.node "art/275/cl/1A" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/275/cl/2/proviso/1" .inForce .proviso
                      (.node "art/275/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/276/cl/3" .inForce .clause
                    (.node "art/276/cl/2" .inForce .clause
                      (.node "art/276/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/278" .omitted .article
                      (.node "art/277" .inForce .article .leaf .leaf)
                      (.leaf))))))
            (.node "art/279A/cl/4/scl/g" .inForce .subClause
              (.node "art/279A/cl/2" .inForce .clause
                (.node "art/279A/cl/10/scl/b" .inForce .subClause
                  (.node "art/279A/cl/1" .inForce .clause
                    (.node "art/279/cl/2" .inForce .clause
                      (.node "art/279/cl/1" .inForce .clause .leaf .leaf)
                      (.node "art/279A" .inForce .article .leaf .leaf))
                    (.node "art/279A/cl/10/scl/a" .inForce .subClause
                      (.node "art/279A/cl/10" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/279A/cl/11/scl/a" .inForce .subClause
                    (.node "art/279A/cl/11" .inForce .clause
                      (.node "art/279A/cl/10/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/279A/cl/11/scl/c" .inForce .subClause
                      (.node "art/279A/cl/11/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/279A/cl/4/scl/a" .inForce .subClause
                  (.node "art/279A/cl/2/scl/c" .inForce .subClause
                    (.node "art/279A/cl/2/scl/b" .inForce .subClause
                      (.node "art/279A/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/279A/cl/4" .inForce .clause
                      (.node "art/279A/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/279A/cl/4/scl/d" .inForce .subClause
                    (.node "art/279A/cl/4/scl/c" .inForce .subClause
                      (.node "art/279A/cl/4/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/279A/cl/4/scl/f" .inForce .subClause
                      (.node "art/279A/cl/4/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/28/cl/3" .inForce .clause
                (.node "art/279A/cl/9" .inForce .clause
                  (.node "art/279A/cl/6" .inForce .clause
                    (.node "art/279A/cl/5" .inForce .clause
                      (.node "art/279A/cl/4/scl/h" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/279A/cl/8" .inForce .clause
                      (.node "art/279A/cl/7" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/28" .inForce .article
                    (.node "art/279A/cl/9/scl/b" .inForce .subClause
                      (.node "art/279A/cl/9/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/28/cl/2" .inForce .clause
                      (.node "art/28/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/280/cl/3/scl/b" .inForce .subClause
                  (.node "art/280/cl/2" .inForce .clause
                    (.node "art/280/cl/1" .inForce .clause
                      (.node "art/280" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/280/cl/3/scl/a" .inForce .subClause
                      (.node "art/280/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/280/cl/3/scl/d" .inForce .subClause
                    (.node "art/280/cl/3/scl/c" .inForce .subClause
                      (.node "art/280/cl/3/scl/bb" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/281" .inForce .article
                      (.node "art/280/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/296" .inForce .article
            (.node "art/289/cl/2" .inForce .clause
              (.node "art/286/cl/1/scl/b" .inForce .subClause
                (.node "art/285" .inForce .article
                  (.node "art/284" .inForce .article
                    (.node "art/283/cl/1" .inForce .clause
                      (.node "art/283" .inForce .article .leaf .leaf)
                      (.node "art/283/cl/2" .inForce .clause .leaf .leaf))
                    (.node "art/284/scl/b" .inForce .subClause
                      (.node "art/284/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/286" .inForce .article
                    (.node "art/285/cl/2" .inForce .clause
                      (.node "art/285/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/286/cl/1/scl/a" .inForce .subClause
                      (.node "art/286/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/288" .inForce .article
                  (.node "art/287" .inForce .article
                    (.node "art/286/cl/3" .inForce .clause
                      (.node "art/286/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/287/scl/b" .inForce .subClause
                      (.node "art/287/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/288/cl/2" .inForce .clause
                    (.node "art/288/cl/1/expl/1" .inForce .explanation
                      (.node "art/288/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/289/cl/1" .inForce .clause
                      (.node "art/289" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/293/cl/1" .inForce .clause
                (.node "art/290/scl/a" .inForce .subClause
                  (.node "art/29/cl/1" .inForce .clause
                    (.node "art/29" .inForce .article
                      (.node "art/289/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/290" .inForce .article
                      (.node "art/29/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/291" .omitted .article
                    (.node "art/290A" .inForce .article
                      (.node "art/290/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/293" .inForce .article
                      (.node "art/292" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/294/scl/b" .inForce .subClause
                  (.node "art/293/cl/4" .inForce .clause
                    (.node "art/293/cl/3" .inForce .clause
                      (.node "art/293/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/294/scl/a" .inForce .subClause
                      (.node "art/294" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/295/cl/1/scl/a" .inForce .subClause
                    (.node "art/295/cl/1" .inForce .clause
                      (.node "art/295" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/295/cl/2" .inForce .clause
                      (.node "art/295/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))))
            (.node "art/30/cl/1" .inForce .clause
              (.node "art/299/cl/2" .inForce .clause
                (.node "art/298" .inForce .article
                  (.node "art/297/cl/1" .inForce .clause
                    (.node "art/296/proviso/1" .inForce .proviso
                      (.node "art/296/expl/1" .inForce .explanation .leaf .leaf)
                      (.node "art/297" .inForce .article .leaf .leaf))
                    (.node "art/297/cl/3" .inForce .clause
                      (.node "art/297/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/298/scl/b" .inForce .subClause
                    (.node "art/298/scl/a" .inForce .subClause
                      (.node "art/298/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/299/cl/1" .inForce .clause
                      (.node "art/299" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/3/scl/a" .inForce .subClause
                  (.node "art/3/expl/1" .inForce .explanation
                    (.node "art/3" .inForce .article
                      (.node "art/2A" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/3/proviso/1" .inForce .proviso
                      (.node "art/3/expl/2" .inForce .explanation .leaf .leaf)
                      (.leaf)))
                  (.node "art/3/scl/d" .inForce .subClause
                    (.node "art/3/scl/c" .inForce .subClause
                      (.node "art/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/30" .inForce .article
                      (.node "art/3/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/303/cl/1" .inForce .clause
                (.node "art/300/cl/2/scl/a" .inForce .subClause
                  (.node "art/300" .inForce .article
                    (.node "art/30/cl/2" .inForce .clause
                      (.node "art/30/cl/1A" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/300/cl/2" .inForce .clause
                      (.node "art/300/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/301" .inForce .article
                    (.node "art/300A" .inForce .article
                      (.node "art/300/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/303" .inForce .article
                      (.node "art/302" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/305" .inForce .article
                  (.node "art/304/proviso/1" .inForce .proviso
                    (.node "art/304" .inForce .article
                      (.node "art/303/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/304/scl/b" .inForce .subClause
                      (.node "art/304/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/308" .inForce .article
                    (.node "art/307" .inForce .article
                      (.node "art/306" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/309/proviso/1" .inForce .proviso
                      (.node "art/309" .inForce .article .leaf .leaf)
                      (.leaf))))))))
        (.node "art/320/cl/5" .inForce .clause
          (.node "art/317/cl/3/scl/a" .inForce .subClause
            (.node "art/312A/cl/3/scl/a" .inForce .subClause
              (.node "art/312" .inForce .article
                (.node "art/311/cl/2/proviso/1" .inForce .proviso
                  (.node "art/311" .inForce .article
                    (.node "art/310/cl/1" .inForce .clause
                      (.node "art/310" .inForce .article .leaf .leaf)
                      (.node "art/310/cl/2" .inForce .clause .leaf .leaf))
                    (.node "art/311/cl/2" .inForce .clause
                      (.node "art/311/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/311/cl/2/scl/b" .inForce .subClause
                    (.node "art/311/cl/2/scl/a" .inForce .subClause
                      (.node "art/311/cl/2/proviso/2" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/311/cl/3" .inForce .clause
                      (.node "art/311/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/312A/cl/1" .inForce .clause
                  (.node "art/312/cl/3" .inForce .clause
                    (.node "art/312/cl/2" .inForce .clause
                      (.node "art/312/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/312A" .inForce .article
                      (.node "art/312/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/312A/cl/1/scl/b" .inForce .subClause
                    (.node "art/312A/cl/1/scl/a" .inForce .subClause
                      (.node "art/312A/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/312A/cl/3" .inForce .clause
                      (.node "art/312A/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/316/cl/1" .inForce .clause
                (.node "art/315/cl/1" .inForce .clause
                  (.node "art/313" .inForce .article
                    (.node "art/312A/cl/4" .inForce .clause
                      (.node "art/312A/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/315" .inForce .article
                      (.node "art/314" .omitted .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/315/cl/4" .inForce .clause
                    (.node "art/315/cl/3" .inForce .clause
                      (.node "art/315/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/316" .inForce .article
                      (.node "art/315/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/316/cl/2/scl/b" .inForce .subClause
                  (.node "art/316/cl/2" .inForce .clause
                    (.node "art/316/cl/1A" .inForce .clause
                      (.node "art/316/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/316/cl/2/scl/a" .inForce .subClause
                      (.node "art/316/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/317/cl/1" .inForce .clause
                    (.node "art/317" .inForce .article
                      (.node "art/316/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/317/cl/3" .inForce .clause
                      (.node "art/317/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/31A/cl/2/scl/b" .inForce .subClause
              (.node "art/31A" .inForce .article
                (.node "art/318/scl/b" .inForce .subClause
                  (.node "art/318" .inForce .article
                    (.node "art/317/cl/3/scl/c" .inForce .subClause
                      (.node "art/317/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.node "art/317/cl/4" .inForce .clause .leaf .leaf))
                    (.node "art/318/scl/a" .inForce .subClause
                      (.node "art/318/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/319/scl/b" .inForce .subClause
                    (.node "art/319/scl/a" .inForce .subClause
                      (.node "art/319" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/319/scl/d" .inForce .subClause
                      (.node "art/319/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/31A/cl/1/scl/c" .inForce .subClause
                  (.node "art/31A/cl/1/proviso/2" .inForce .proviso
                    (.node "art/31A/cl/1/proviso/1" .inForce .proviso
                      (.node "art/31A/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/31A/cl/1/scl/b" .inForce .subClause
                      (.node "art/31A/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/31A/cl/2" .inForce .clause
                    (.node "art/31A/cl/1/scl/e" .inForce .subClause
                      (.node "art/31A/cl/1/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/31A/cl/2/scl/a/item/i" .inForce .item
                      (.node "art/31A/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/32/cl/4" .inForce .clause
                (.node "art/31C/proviso/1" .judiciallyStruckDown .proviso
                  (.node "art/31A/cl/2/scl/ii/item/iii" .inForce .item
                    (.node "art/31A/cl/2/scl/ii/item/ii" .inForce .item
                      (.node "art/31A/cl/2/scl/ii" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/31C" .inForce .article
                      (.node "art/31B" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/32/cl/1" .inForce .clause
                    (.node "art/32" .inForce .article
                      (.node "art/31D" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/32/cl/3" .inForce .clause
                      (.node "art/32/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/320/cl/3/scl/a" .inForce .subClause
                  (.node "art/320/cl/2" .inForce .clause
                    (.node "art/320/cl/1" .inForce .clause
                      (.node "art/320" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/320/cl/3/proviso/1" .inForce .proviso
                      (.node "art/320/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/320/cl/3/scl/d" .inForce .subClause
                    (.node "art/320/cl/3/scl/c" .inForce .subClause
                      (.node "art/320/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/320/cl/4" .inForce .clause
                      (.node "art/320/cl/3/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/325" .inForce .article
            (.node "art/323B/cl/2/scl/f" .inForce .subClause
              (.node "art/323A/cl/2/scl/e" .inForce .subClause
                (.node "art/323A/cl/1" .inForce .clause
                  (.node "art/323/cl/1" .inForce .clause
                    (.node "art/322" .inForce .article
                      (.node "art/321" .inForce .article .leaf .leaf)
                      (.node "art/323" .inForce .article .leaf .leaf))
                    (.node "art/323A" .inForce .article
                      (.node "art/323/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/323A/cl/2/scl/b" .inForce .subClause
                    (.node "art/323A/cl/2/scl/a" .inForce .subClause
                      (.node "art/323A/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/323A/cl/2/scl/d" .judiciallyStruckDown .subClause
                      (.node "art/323A/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/323B/cl/2" .inForce .clause
                  (.node "art/323A/cl/3" .inForce .clause
                    (.node "art/323A/cl/2/scl/g" .inForce .subClause
                      (.node "art/323A/cl/2/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/323B/cl/1" .inForce .clause
                      (.node "art/323B" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/323B/cl/2/scl/c" .inForce .subClause
                    (.node "art/323B/cl/2/scl/b" .inForce .subClause
                      (.node "art/323B/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/323B/cl/2/scl/e" .inForce .subClause
                      (.node "art/323B/cl/2/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/323B/cl/3/scl/f" .inForce .subClause
                (.node "art/323B/cl/3" .inForce .clause
                  (.node "art/323B/cl/2/scl/i" .inForce .subClause
                    (.node "art/323B/cl/2/scl/h" .inForce .subClause
                      (.node "art/323B/cl/2/scl/g" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/323B/cl/2/scl/j" .inForce .subClause
                      (.node "art/323B/cl/2/scl/i/item/i" .inForce .item .leaf .leaf)
                      (.leaf)))
                  (.node "art/323B/cl/3/scl/c" .inForce .subClause
                    (.node "art/323B/cl/3/scl/b" .inForce .subClause
                      (.node "art/323B/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/323B/cl/3/scl/e" .inForce .subClause
                      (.node "art/323B/cl/3/scl/d" .judiciallyStruckDown .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/324/cl/3" .inForce .clause
                  (.node "art/324" .inForce .article
                    (.node "art/323B/cl/4/expl/1" .inForce .explanation
                      (.node "art/323B/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/324/cl/2" .inForce .clause
                      (.node "art/324/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/324/cl/5/proviso/1" .inForce .proviso
                    (.node "art/324/cl/5" .inForce .clause
                      (.node "art/324/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/324/cl/6" .inForce .clause
                      (.node "art/324/cl/5/proviso/2" .inForce .proviso .leaf .leaf)
                      (.leaf))))))
            (.node "art/330A/cl/2" .inForce .clause
              (.node "art/33/scl/d" .inForce .subClause
                (.node "art/329A" .omitted .article
                  (.node "art/329" .inForce .article
                    (.node "art/327" .inForce .article
                      (.node "art/326" .inForce .article .leaf .leaf)
                      (.node "art/328" .inForce .article .leaf .leaf))
                    (.node "art/329/scl/b" .inForce .subClause
                      (.node "art/329/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/33/scl/a" .inForce .subClause
                    (.node "art/33" .inForce .article
                      (.node "art/32A" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/33/scl/c" .inForce .subClause
                      (.node "art/33/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/330/cl/2" .inForce .clause
                  (.node "art/330/cl/1/scl/a" .inForce .subClause
                    (.node "art/330/cl/1" .inForce .clause
                      (.node "art/330" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/330/cl/1/scl/c" .inForce .subClause
                      (.node "art/330/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/330/cl/3/proviso/1" .inForce .proviso
                    (.node "art/330/cl/3/expl/1" .inForce .explanation
                      (.node "art/330/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/330A/cl/1" .inForce .clause
                      (.node "art/330A" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/332/cl/5" .inForce .clause
                (.node "art/332/cl/3" .inForce .clause
                  (.node "art/332" .inForce .article
                    (.node "art/331" .inForce .article
                      (.node "art/330A/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/332/cl/2" .inForce .clause
                      (.node "art/332/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/332/cl/3A/scl/b" .inForce .subClause
                    (.node "art/332/cl/3A/scl/a" .inForce .subClause
                      (.node "art/332/cl/3A" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/332/cl/4" .inForce .clause
                      (.node "art/332/cl/3B" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/332A/cl/3" .inForce .clause
                  (.node "art/332A" .inForce .article
                    (.node "art/332/cl/6/proviso/1" .inForce .proviso
                      (.node "art/332/cl/6" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/332A/cl/2" .inForce .clause
                      (.node "art/332A/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/334/proviso/1" .inForce .proviso
                    (.node "art/334" .inForce .article
                      (.node "art/333" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/334/scl/b" .inForce .subClause
                      (.node "art/334/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))))))))))
  (.node "art/94/proviso/1" .inForce .proviso
    (.node "art/371A/cl/2/scl/ii" .inForce .subClause
      (.node "art/357" .inForce .article
        (.node "art/342A/cl/2/expl/1" .inForce .explanation
          (.node "art/338A/cl/7" .inForce .clause
            (.node "art/338/cl/5/scl/e" .inForce .subClause
              (.node "art/337/proviso/2" .inForce .proviso
                (.node "art/336" .inForce .article
                  (.node "art/334A/cl/4" .inForce .clause
                    (.node "art/334A/cl/2" .inForce .clause
                      (.node "art/334A/cl/1" .inForce .clause .leaf .leaf)
                      (.node "art/334A/cl/3" .inForce .clause .leaf .leaf))
                    (.node "art/335/proviso/1" .inForce .proviso
                      (.node "art/335" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/336/cl/2" .inForce .clause
                    (.node "art/336/cl/1/proviso/1" .inForce .proviso
                      (.node "art/336/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/337/proviso/1" .inForce .proviso
                      (.node "art/337" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/338/cl/4" .inForce .clause
                  (.node "art/338/cl/10" .inForce .clause
                    (.node "art/338/cl/1" .inForce .clause
                      (.node "art/338" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/338/cl/3" .inForce .clause
                      (.node "art/338/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/338/cl/5/scl/b" .inForce .subClause
                    (.node "art/338/cl/5/scl/a" .inForce .subClause
                      (.node "art/338/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/338/cl/5/scl/d" .inForce .subClause
                      (.node "art/338/cl/5/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/338A/cl/1" .inForce .clause
                (.node "art/338/cl/8/scl/c" .inForce .subClause
                  (.node "art/338/cl/8" .inForce .clause
                    (.node "art/338/cl/6" .inForce .clause
                      (.node "art/338/cl/5/scl/f" .inForce .subClause .leaf .leaf)
                      (.node "art/338/cl/7" .inForce .clause .leaf .leaf))
                    (.node "art/338/cl/8/scl/b" .inForce .subClause
                      (.node "art/338/cl/8/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/338/cl/8/scl/f" .inForce .subClause
                    (.node "art/338/cl/8/scl/e" .inForce .subClause
                      (.node "art/338/cl/8/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/338A" .inForce .article
                      (.node "art/338/cl/9" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/338A/cl/5/scl/b" .inForce .subClause
                  (.node "art/338A/cl/4" .inForce .clause
                    (.node "art/338A/cl/3" .inForce .clause
                      (.node "art/338A/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/338A/cl/5/scl/a" .inForce .subClause
                      (.node "art/338A/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/338A/cl/5/scl/e" .inForce .subClause
                    (.node "art/338A/cl/5/scl/d" .inForce .subClause
                      (.node "art/338A/cl/5/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/338A/cl/6" .inForce .clause
                      (.node "art/338A/cl/5/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf))))))
            (.node "art/338B/cl/8/scl/b" .inForce .subClause
              (.node "art/338B/cl/4" .inForce .clause
                (.node "art/338A/cl/8/scl/f" .inForce .subClause
                  (.node "art/338A/cl/8/scl/c" .inForce .subClause
                    (.node "art/338A/cl/8/scl/a" .inForce .subClause
                      (.node "art/338A/cl/8" .inForce .clause .leaf .leaf)
                      (.node "art/338A/cl/8/scl/b" .inForce .subClause .leaf .leaf))
                    (.node "art/338A/cl/8/scl/e" .inForce .subClause
                      (.node "art/338A/cl/8/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/338B/cl/1" .inForce .clause
                    (.node "art/338B" .inForce .article
                      (.node "art/338A/cl/9" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/338B/cl/3" .inForce .clause
                      (.node "art/338B/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/338B/cl/5/scl/e" .inForce .subClause
                  (.node "art/338B/cl/5/scl/b" .inForce .subClause
                    (.node "art/338B/cl/5/scl/a" .inForce .subClause
                      (.node "art/338B/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/338B/cl/5/scl/d" .inForce .subClause
                      (.node "art/338B/cl/5/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/338B/cl/7" .inForce .clause
                    (.node "art/338B/cl/6" .inForce .clause
                      (.node "art/338B/cl/5/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/338B/cl/8/scl/a" .inForce .subClause
                      (.node "art/338B/cl/8" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/340/cl/1" .inForce .clause
                (.node "art/338B/cl/9/proviso/1" .inForce .proviso
                  (.node "art/338B/cl/8/scl/e" .inForce .subClause
                    (.node "art/338B/cl/8/scl/d" .inForce .subClause
                      (.node "art/338B/cl/8/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/338B/cl/9" .inForce .clause
                      (.node "art/338B/cl/8/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/339/cl/2" .inForce .clause
                    (.node "art/339/cl/1" .inForce .clause
                      (.node "art/339" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/340" .inForce .article
                      (.node "art/34" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/342" .inForce .article
                  (.node "art/341" .inForce .article
                    (.node "art/340/cl/3" .inForce .clause
                      (.node "art/340/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/341/cl/2" .inForce .clause
                      (.node "art/341/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/342A" .inForce .article
                    (.node "art/342/cl/2" .inForce .clause
                      (.node "art/342/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/342A/cl/2" .inForce .clause
                      (.node "art/342A/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/350A" .inForce .article
            (.node "art/347" .inForce .article
              (.node "art/344/cl/2/scl/b" .inForce .subClause
                (.node "art/343/cl/3/scl/a" .inForce .subClause
                  (.node "art/343/cl/2" .inForce .clause
                    (.node "art/343" .inForce .article
                      (.node "art/342A/cl/3" .inForce .clause .leaf .leaf)
                      (.node "art/343/cl/1" .inForce .clause .leaf .leaf))
                    (.node "art/343/cl/3" .inForce .clause
                      (.node "art/343/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/344/cl/1" .inForce .clause
                    (.node "art/344" .inForce .article
                      (.node "art/343/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/344/cl/2/scl/a" .inForce .subClause
                      (.node "art/344/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/344/cl/5" .inForce .clause
                  (.node "art/344/cl/2/scl/e" .inForce .subClause
                    (.node "art/344/cl/2/scl/d" .inForce .subClause
                      (.node "art/344/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/344/cl/4" .inForce .clause
                      (.node "art/344/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/345/proviso/1" .inForce .proviso
                    (.node "art/345" .inForce .article
                      (.node "art/344/cl/6" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/346/proviso/1" .inForce .proviso
                      (.node "art/346" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/348/cl/3/item/iii" .inForce .item
                (.node "art/348/cl/1/scl/ii" .inForce .subClause
                  (.node "art/348/cl/1/scl/a" .inForce .subClause
                    (.node "art/348/cl/1" .inForce .clause
                      (.node "art/348" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/348/cl/1/scl/b/item/i" .inForce .item
                      (.node "art/348/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/348/cl/2" .inForce .clause
                    (.node "art/348/cl/1/scl/ii/item/iii" .inForce .item
                      (.node "art/348/cl/1/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/348/cl/3" .inForce .clause
                      (.node "art/348/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/35/scl/b" .inForce .subClause
                  (.node "art/35/expl/1" .inForce .explanation
                    (.node "art/35" .inForce .article
                      (.node "art/349" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/35/scl/a/item/i" .inForce .item
                      (.node "art/35/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/35/scl/ii" .inForce .subClause
                    (.node "art/35/scl/b/item/ii" .inForce .item
                      (.node "art/35/scl/b/item/i" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/350" .inForce .article
                      (.node "art/35/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))))))
            (.node "art/353/scl/b/item/i" .inForce .item
              (.node "art/352/cl/5/proviso/1" .inForce .proviso
                (.node "art/352/cl/1/expl/1" .inForce .explanation
                  (.node "art/351" .inForce .article
                    (.node "art/350B/cl/1" .inForce .clause
                      (.node "art/350B" .inForce .article .leaf .leaf)
                      (.node "art/350B/cl/2" .inForce .clause .leaf .leaf))
                    (.node "art/352/cl/1" .inForce .clause
                      (.node "art/352" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/352/cl/4" .inForce .clause
                    (.node "art/352/cl/3" .inForce .clause
                      (.node "art/352/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/352/cl/5" .inForce .clause
                      (.node "art/352/cl/4/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/352/cl/8/scl/b" .inForce .subClause
                  (.node "art/352/cl/7" .inForce .clause
                    (.node "art/352/cl/6" .inForce .clause
                      (.node "art/352/cl/5/proviso/2" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/352/cl/8/scl/a" .inForce .subClause
                      (.node "art/352/cl/8" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/353/proviso/1" .inForce .proviso
                    (.node "art/353" .inForce .article
                      (.node "art/352/cl/9" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/353/scl/b" .inForce .subClause
                      (.node "art/353/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/356/cl/1/scl/c" .inForce .subClause
                (.node "art/355" .inForce .article
                  (.node "art/354" .inForce .article
                    (.node "art/353/scl/ii/item/ii" .inForce .item
                      (.node "art/353/scl/ii" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/354/cl/2" .inForce .clause
                      (.node "art/354/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/356/cl/1/proviso/1" .inForce .proviso
                    (.node "art/356/cl/1" .inForce .clause
                      (.node "art/356" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/356/cl/1/scl/b" .inForce .subClause
                      (.node "art/356/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/356/cl/4/proviso/2" .inForce .proviso
                  (.node "art/356/cl/3/proviso/1" .inForce .proviso
                    (.node "art/356/cl/3" .inForce .clause
                      (.node "art/356/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/356/cl/4/proviso/1" .inForce .proviso
                      (.node "art/356/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/356/cl/5/proviso/1" .inForce .proviso
                    (.node "art/356/cl/5" .inForce .clause
                      (.node "art/356/cl/4/proviso/3" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/356/cl/5/scl/b" .inForce .subClause
                      (.node "art/356/cl/5/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))))))
        (.node "art/366/cl/25/scl/a" .inForce .subClause
          (.node "art/361A/cl/2" .inForce .clause
            (.node "art/360/cl/1" .inForce .clause
              (.node "art/359/cl/1" .inForce .clause
                (.node "art/358/cl/1" .inForce .clause
                  (.node "art/357/cl/1/scl/c" .inForce .subClause
                    (.node "art/357/cl/1/scl/a" .inForce .subClause
                      (.node "art/357/cl/1" .inForce .clause .leaf .leaf)
                      (.node "art/357/cl/1/scl/b" .inForce .subClause .leaf .leaf))
                    (.node "art/358" .inForce .article
                      (.node "art/357/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/358/cl/2/scl/a" .inForce .subClause
                    (.node "art/358/cl/2" .inForce .clause
                      (.node "art/358/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/359" .inForce .article
                      (.node "art/358/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/359/cl/2" .inForce .clause
                  (.node "art/359/cl/1B" .inForce .clause
                    (.node "art/359/cl/1A/proviso/1" .inForce .proviso
                      (.node "art/359/cl/1A" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/359/cl/1B/scl/b" .inForce .subClause
                      (.node "art/359/cl/1B/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/359A" .omitted .article
                    (.node "art/359/cl/3" .inForce .clause
                      (.node "art/359/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/360" .inForce .article
                      (.node "art/36" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/360/cl/4/scl/ii/item/ii" .inForce .item
                (.node "art/360/cl/3" .inForce .clause
                  (.node "art/360/cl/2/scl/a" .inForce .subClause
                    (.node "art/360/cl/2/proviso/1" .inForce .proviso
                      (.node "art/360/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/360/cl/2/scl/c" .inForce .subClause
                      (.node "art/360/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/360/cl/4/scl/a/item/i" .inForce .item
                    (.node "art/360/cl/4/scl/a" .inForce .subClause
                      (.node "art/360/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/360/cl/4/scl/ii" .inForce .subClause
                      (.node "art/360/cl/4/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/361/cl/2" .inForce .clause
                  (.node "art/361/cl/1" .inForce .clause
                    (.node "art/361" .inForce .article
                      (.node "art/360/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/361/cl/1/proviso/2" .inForce .proviso
                      (.node "art/361/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/361A" .inForce .article
                    (.node "art/361/cl/4" .inForce .clause
                      (.node "art/361/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/361A/cl/1/proviso/1" .inForce .proviso
                      (.node "art/361A/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/365" .inForce .article
              (.node "art/363/cl/2/scl/a" .inForce .subClause
                (.node "art/361B/scl/ii" .inForce .subClause
                  (.node "art/361B/scl/a" .inForce .subClause
                    (.node "art/361B" .inForce .article
                      (.node "art/361A/cl/2/expl/1" .inForce .explanation .leaf .leaf)
                      (.node "art/361B/expl/1" .inForce .explanation .leaf .leaf))
                    (.node "art/361B/scl/b/item/i" .inForce .item
                      (.node "art/361B/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/363" .inForce .article
                    (.node "art/362" .omitted .article
                      (.node "art/361B/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/363/cl/2" .inForce .clause
                      (.node "art/363/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/364/cl/1" .inForce .clause
                  (.node "art/363A/scl/a" .inForce .subClause
                    (.node "art/363A" .inForce .article
                      (.node "art/363/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/364" .inForce .article
                      (.node "art/363A/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/364/cl/2" .inForce .clause
                    (.node "art/364/cl/1/scl/b" .inForce .subClause
                      (.node "art/364/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/364/cl/2/scl/b" .inForce .subClause
                      (.node "art/364/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/366/cl/16" .inForce .clause
                (.node "art/366/cl/12A" .inForce .clause
                  (.node "art/366/cl/10" .inForce .clause
                    (.node "art/366/cl/1" .inForce .clause
                      (.node "art/366" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/366/cl/12" .inForce .clause
                      (.node "art/366/cl/11" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/366/cl/14/scl/a" .inForce .subClause
                    (.node "art/366/cl/14" .inForce .clause
                      (.node "art/366/cl/13" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/366/cl/15" .inForce .clause
                      (.node "art/366/cl/14/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/366/cl/20/scl/a" .inForce .subClause
                  (.node "art/366/cl/19" .inForce .clause
                    (.node "art/366/cl/18" .inForce .clause
                      (.node "art/366/cl/17" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/366/cl/20" .inForce .clause
                      (.node "art/366/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/366/cl/23" .inForce .clause
                    (.node "art/366/cl/22" .inForce .clause
                      (.node "art/366/cl/20/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/366/cl/25" .inForce .clause
                      (.node "art/366/cl/24" .inForce .clause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/370/cl/1/scl/ii" .inForce .subClause
            (.node "art/368/cl/2/proviso/1" .inForce .proviso
              (.node "art/366/cl/7" .inForce .clause
                (.node "art/366/cl/4" .inForce .clause
                  (.node "art/366/cl/25/scl/e" .inForce .subClause
                    (.node "art/366/cl/25/scl/c" .inForce .subClause
                      (.node "art/366/cl/25/scl/b" .inForce .subClause .leaf .leaf)
                      (.node "art/366/cl/25/scl/d" .inForce .subClause .leaf .leaf))
                    (.node "art/366/cl/3" .inForce .clause
                      (.node "art/366/cl/25/scl/f" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/366/cl/6/scl/a" .inForce .subClause
                    (.node "art/366/cl/6" .inForce .clause
                      (.node "art/366/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/366/cl/6/scl/c" .inForce .subClause
                      (.node "art/366/cl/6/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/367/cl/3" .inForce .clause
                  (.node "art/367" .inForce .article
                    (.node "art/366/cl/9" .inForce .clause
                      (.node "art/366/cl/8" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/367/cl/2" .inForce .clause
                      (.node "art/367/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/368" .inForce .article
                    (.node "art/367/cl/4" .inForce .clause
                      (.node "art/367/cl/3/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/368/cl/2" .inForce .clause
                      (.node "art/368/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/37" .inForce .article
                (.node "art/368/cl/3" .inForce .clause
                  (.node "art/368/cl/2/scl/c" .inForce .subClause
                    (.node "art/368/cl/2/scl/b" .inForce .subClause
                      (.node "art/368/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/368/cl/2/scl/e" .inForce .subClause
                      (.node "art/368/cl/2/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/369" .inForce .article
                    (.node "art/368/cl/5" .inForce .clause
                      (.node "art/368/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/369/scl/b" .inForce .subClause
                      (.node "art/369/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/370/cl/1/scl/a" .inForce .subClause
                  (.node "art/370/cl/1/expl/1" .inForce .explanation
                    (.node "art/370/cl/1" .inForce .clause
                      (.node "art/370" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/370/cl/1/proviso/2" .inForce .proviso
                      (.node "art/370/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/370/cl/1/scl/c" .inForce .subClause
                    (.node "art/370/cl/1/scl/b/item/i" .inForce .item
                      (.node "art/370/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/370/cl/1/scl/d/item/i" .inForce .item
                      (.node "art/370/cl/1/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf))))))
            (.node "art/371A/cl/1/scl/ii" .inForce .subClause
              (.node "art/371A/cl/1/proviso/1" .inForce .proviso
                (.node "art/371-I" .inForce .article
                  (.node "art/370/cl/3" .inForce .clause
                    (.node "art/370/cl/2" .inForce .clause
                      (.node "art/370/cl/1/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.node "art/370/cl/2/item/ii" .inForce .item .leaf .leaf))
                    (.node "art/371" .inForce .article
                      (.node "art/370/cl/3/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/371/scl/c" .inForce .subClause
                    (.node "art/371/scl/b" .inForce .subClause
                      (.node "art/371/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371A/cl/1" .inForce .clause
                      (.node "art/371A" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/371A/cl/1/scl/c" .inForce .subClause
                  (.node "art/371A/cl/1/scl/a" .inForce .subClause
                    (.node "art/371A/cl/1/proviso/3" .inForce .proviso
                      (.node "art/371A/cl/1/proviso/2" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/371A/cl/1/scl/b" .inForce .subClause
                      (.node "art/371A/cl/1/scl/a/item/i" .inForce .item .leaf .leaf)
                      (.leaf)))
                  (.node "art/371A/cl/1/scl/d/item/ii" .inForce .item
                    (.node "art/371A/cl/1/scl/d/item/i" .inForce .item
                      (.node "art/371A/cl/1/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371A/cl/1/scl/d/item/iv" .inForce .item
                      (.node "art/371A/cl/1/scl/d/item/iii" .inForce .item .leaf .leaf)
                      (.leaf)))))
              (.node "art/371A/cl/2/scl/b" .inForce .subClause
                (.node "art/371A/cl/1/scl/v/item/v" .inForce .item
                  (.node "art/371A/cl/1/scl/iv" .inForce .subClause
                    (.node "art/371A/cl/1/scl/ii/item/iii" .inForce .item
                      (.node "art/371A/cl/1/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/371A/cl/1/scl/v" .inForce .subClause
                      (.node "art/371A/cl/1/scl/iv/item/iv" .inForce .item .leaf .leaf)
                      (.leaf)))
                  (.node "art/371A/cl/2" .inForce .clause
                    (.node "art/371A/cl/1/scl/vi/item/vi" .inForce .item
                      (.node "art/371A/cl/1/scl/vi" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371A/cl/2/scl/a" .inForce .subClause
                      (.node "art/371A/cl/2/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/371A/cl/2/scl/g" .inForce .subClause
                  (.node "art/371A/cl/2/scl/e" .inForce .subClause
                    (.node "art/371A/cl/2/scl/d" .inForce .subClause
                      (.node "art/371A/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371A/cl/2/scl/f" .inForce .subClause
                      (.node "art/371A/cl/2/scl/e/item/i" .inForce .item .leaf .leaf)
                      (.leaf)))
                  (.node "art/371A/cl/2/scl/i/item/i" .inForce .item
                    (.node "art/371A/cl/2/scl/i" .inForce .subClause
                      (.node "art/371A/cl/2/scl/h" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371A/cl/2/scl/i/item/iii" .inForce .item
                      (.node "art/371A/cl/2/scl/i/item/ii" .inForce .item .leaf .leaf)
                      (.leaf)))))))))
      (.node "art/51A/scl/k" .inForce .subClause
        (.node "art/372/cl/3/scl/a" .inForce .subClause
          (.node "art/371F/scl/c" .inForce .subClause
            (.node "art/371D/cl/3/scl/b" .inForce .subClause
              (.node "art/371D/cl/2" .inForce .clause
                (.node "art/371C/cl/1" .inForce .clause
                  (.node "art/371A/cl/3/proviso/1" .inForce .proviso
                    (.node "art/371A/cl/3" .inForce .clause
                      (.node "art/371A/cl/2/scl/ii/item/ii" .inForce .item .leaf .leaf)
                      (.node "art/371A/cl/3/expl/1" .inForce .explanation .leaf .leaf))
                    (.node "art/371C" .inForce .article
                      (.node "art/371B" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/371D" .inForce .article
                    (.node "art/371C/cl/2/expl/1" .inForce .explanation
                      (.node "art/371C/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/371D/cl/10" .inForce .clause
                      (.node "art/371D/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/371D/cl/2/scl/c/item/ii" .inForce .item
                  (.node "art/371D/cl/2/scl/b/item/i" .inForce .item
                    (.node "art/371D/cl/2/scl/b" .inForce .subClause
                      (.node "art/371D/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371D/cl/2/scl/c/item/i" .inForce .item
                      (.node "art/371D/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/371D/cl/2/scl/ii/item/iii" .inForce .item
                    (.node "art/371D/cl/2/scl/ii/item/ii" .inForce .item
                      (.node "art/371D/cl/2/scl/ii" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371D/cl/3/scl/a" .inForce .subClause
                      (.node "art/371D/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/371D/cl/9" .inForce .clause
                (.node "art/371D/cl/4/scl/d" .inForce .subClause
                  (.node "art/371D/cl/4/scl/a" .inForce .subClause
                    (.node "art/371D/cl/4" .inForce .clause
                      (.node "art/371D/cl/3/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371D/cl/4/scl/c" .inForce .subClause
                      (.node "art/371D/cl/4/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/371D/cl/6" .inForce .clause
                    (.node "art/371D/cl/5/proviso/1" .inForce .proviso
                      (.node "art/371D/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/371D/cl/8" .inForce .clause
                      (.node "art/371D/cl/7" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/371E" .inForce .article
                  (.node "art/371D/cl/9/scl/b" .inForce .subClause
                    (.node "art/371D/cl/9/scl/a/item/i" .inForce .item
                      (.node "art/371D/cl/9/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371D/cl/9/scl/ii/item/ii" .inForce .item
                      (.node "art/371D/cl/9/scl/ii" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/371F/scl/a" .inForce .subClause
                    (.node "art/371F/proviso/1" .inForce .proviso
                      (.node "art/371F" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/371F/scl/b/item/i" .inForce .item
                      (.node "art/371F/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))))
            (.node "art/371G/scl/ii/item/iii" .inForce .item
              (.node "art/371F/scl/l" .inForce .subClause
                (.node "art/371F/scl/i/item/i" .inForce .item
                  (.node "art/371F/scl/g" .inForce .subClause
                    (.node "art/371F/scl/e" .inForce .subClause
                      (.node "art/371F/scl/d" .inForce .subClause .leaf .leaf)
                      (.node "art/371F/scl/f" .inForce .subClause .leaf .leaf))
                    (.node "art/371F/scl/i" .inForce .subClause
                      (.node "art/371F/scl/h" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/371F/scl/ii/item/iii" .inForce .item
                    (.node "art/371F/scl/ii/item/ii" .inForce .item
                      (.node "art/371F/scl/ii" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371F/scl/k" .inForce .subClause
                      (.node "art/371F/scl/j" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/371G/proviso/1" .inForce .proviso
                  (.node "art/371F/scl/o" .inForce .subClause
                    (.node "art/371F/scl/n" .inForce .subClause
                      (.node "art/371F/scl/m" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371G" .inForce .article
                      (.node "art/371F/scl/p" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/371G/scl/b" .inForce .subClause
                    (.node "art/371G/scl/a/item/i" .inForce .item
                      (.node "art/371G/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371G/scl/ii/item/ii" .inForce .item
                      (.node "art/371G/scl/ii" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/371J/cl/1/scl/c" .inForce .subClause
                (.node "art/371H/scl/a" .inForce .subClause
                  (.node "art/371H" .inForce .article
                    (.node "art/371G/scl/iv/item/iv" .inForce .item
                      (.node "art/371G/scl/iv" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371H/proviso/2" .inForce .proviso
                      (.node "art/371H/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/371J/cl/1" .inForce .clause
                    (.node "art/371J" .inForce .article
                      (.node "art/371H/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/371J/cl/1/scl/b" .inForce .subClause
                      (.node "art/371J/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/372/cl/2" .inForce .clause
                  (.node "art/371J/cl/2/scl/b" .inForce .subClause
                    (.node "art/371J/cl/2/scl/a" .inForce .subClause
                      (.node "art/371J/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/372/cl/1" .inForce .clause
                      (.node "art/372" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/372/cl/3/expl/2" .inForce .explanation
                    (.node "art/372/cl/3/expl/1" .inForce .explanation
                      (.node "art/372/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/372/cl/3/expl/4" .inForce .explanation
                      (.node "art/372/cl/3/expl/3" .inForce .explanation .leaf .leaf)
                      (.leaf)))))))
          (.node "art/392/cl/3" .inForce .clause
            (.node "art/38/cl/2" .inForce .clause
              (.node "art/376" .inForce .article
                (.node "art/374/cl/1" .inForce .clause
                  (.node "art/372A/cl/2" .inForce .clause
                    (.node "art/372A" .inForce .article
                      (.node "art/372/cl/3/scl/b" .inForce .subClause .leaf .leaf)
                      (.node "art/372A/cl/1" .inForce .clause .leaf .leaf))
                    (.node "art/374" .inForce .article
                      (.node "art/373" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/374/cl/4" .inForce .clause
                    (.node "art/374/cl/3" .inForce .clause
                      (.node "art/374/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/375" .inForce .article
                      (.node "art/374/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/378/cl/1" .inForce .clause
                  (.node "art/376/cl/3" .inForce .clause
                    (.node "art/376/cl/2" .inForce .clause
                      (.node "art/376/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/378" .inForce .article
                      (.node "art/377" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/379" .omitted .article
                    (.node "art/378A" .inForce .article
                      (.node "art/378/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/38/cl/1" .inForce .clause
                      (.node "art/38" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/39/scl/a" .inForce .subClause
                (.node "art/385" .omitted .article
                  (.node "art/382" .omitted .article
                    (.node "art/381" .omitted .article
                      (.node "art/380" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/384" .omitted .article
                      (.node "art/383" .omitted .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/388" .omitted .article
                    (.node "art/387" .omitted .article
                      (.node "art/386" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/39" .inForce .article
                      (.node "art/389" .omitted .article .leaf .leaf)
                      (.leaf))))
                (.node "art/390" .omitted .article
                  (.node "art/39/scl/d" .inForce .subClause
                    (.node "art/39/scl/c" .inForce .subClause
                      (.node "art/39/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/39/scl/f" .inForce .subClause
                      (.node "art/39/scl/e" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/392/cl/1" .inForce .clause
                    (.node "art/392" .inForce .article
                      (.node "art/391" .omitted .article .leaf .leaf)
                      (.leaf))
                    (.node "art/392/cl/2" .inForce .clause
                      (.node "art/392/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))))
            (.node "art/48A" .inForce .article
              (.node "art/4/cl/2" .inForce .clause
                (.node "art/394A/cl/2" .inForce .clause
                  (.node "art/394A/cl/1" .inForce .clause
                    (.node "art/394" .inForce .article
                      (.node "art/393" .inForce .article .leaf .leaf)
                      (.node "art/394A" .inForce .article .leaf .leaf))
                    (.node "art/394A/cl/1/scl/b" .inForce .subClause
                      (.node "art/394A/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/39A" .inForce .article
                    (.node "art/395" .inForce .article
                      (.node "art/394A/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/4/cl/1" .inForce .clause
                      (.node "art/4" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/43B" .inForce .article
                  (.node "art/42" .inForce .article
                    (.node "art/41" .inForce .article
                      (.node "art/40" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/43A" .inForce .article
                      (.node "art/43" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/46" .inForce .article
                    (.node "art/45" .inForce .article
                      (.node "art/44" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/48" .inForce .article
                      (.node "art/47" .inForce .article .leaf .leaf)
                      (.leaf)))))
              (.node "art/51A" .inForce .article
                (.node "art/50" .inForce .article
                  (.node "art/5/scl/a" .inForce .subClause
                    (.node "art/5" .inForce .article
                      (.node "art/49" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/5/scl/c" .inForce .subClause
                      (.node "art/5/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/51/scl/b" .inForce .subClause
                    (.node "art/51/scl/a" .inForce .subClause
                      (.node "art/51" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/51/scl/d" .inForce .subClause
                      (.node "art/51/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/51A/scl/f" .inForce .subClause
                  (.node "art/51A/scl/c" .inForce .subClause
                    (.node "art/51A/scl/b" .inForce .subClause
                      (.node "art/51A/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/51A/scl/e" .inForce .subClause
                      (.node "art/51A/scl/d" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/51A/scl/i" .inForce .subClause
                    (.node "art/51A/scl/h" .inForce .subClause
                      (.node "art/51A/scl/g" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/51A/scl/j" .inForce .subClause
                      (.node "art/51A/scl/i/item/i" .inForce .item .leaf .leaf)
                      (.leaf))))))))
        (.node "art/73" .inForce .article
          (.node "art/61/cl/1" .inForce .clause
            (.node "art/56/cl/1/scl/b" .inForce .subClause
              (.node "art/55/cl/1" .inForce .clause
                (.node "art/53/cl/3/scl/b" .inForce .subClause
                  (.node "art/53/cl/2" .inForce .clause
                    (.node "art/53" .inForce .article
                      (.node "art/52" .inForce .article .leaf .leaf)
                      (.node "art/53/cl/1" .inForce .clause .leaf .leaf))
                    (.node "art/53/cl/3/scl/a" .inForce .subClause
                      (.node "art/53/cl/3" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/54/scl/a" .inForce .subClause
                    (.node "art/54/expl/1" .inForce .explanation
                      (.node "art/54" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/55" .inForce .article
                      (.node "art/54/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))))
                (.node "art/55/cl/3/expl/1" .inForce .explanation
                  (.node "art/55/cl/2/scl/b" .inForce .subClause
                    (.node "art/55/cl/2/scl/a" .inForce .subClause
                      (.node "art/55/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/55/cl/3" .inForce .clause
                      (.node "art/55/cl/2/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/56/cl/1" .inForce .clause
                    (.node "art/56" .inForce .article
                      (.node "art/55/cl/3/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/56/cl/1/scl/a" .inForce .subClause
                      (.node "art/56/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))))
              (.node "art/59/cl/1" .inForce .clause
                (.node "art/58/cl/1/scl/a" .inForce .subClause
                  (.node "art/57" .inForce .article
                    (.node "art/56/cl/2" .inForce .clause
                      (.node "art/56/cl/1/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/58/cl/1" .inForce .clause
                      (.node "art/58" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/58/cl/2" .inForce .clause
                    (.node "art/58/cl/1/scl/c" .inForce .subClause
                      (.node "art/58/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/59" .inForce .article
                      (.node "art/58/cl/2/expl/1" .inForce .explanation .leaf .leaf)
                      (.leaf))))
                (.node "art/6/scl/a" .inForce .subClause
                  (.node "art/59/cl/4" .inForce .clause
                    (.node "art/59/cl/3" .inForce .clause
                      (.node "art/59/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/6/proviso/1" .inForce .proviso
                      (.node "art/6" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/6/scl/ii/item/ii" .inForce .item
                    (.node "art/6/scl/ii" .inForce .subClause
                      (.node "art/6/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/61" .inForce .article
                      (.node "art/60" .inForce .article .leaf .leaf)
                      (.leaf))))))
            (.node "art/67" .inForce .article
              (.node "art/65/cl/1" .inForce .clause
                (.node "art/62/cl/1" .inForce .clause
                  (.node "art/61/cl/3" .inForce .clause
                    (.node "art/61/cl/2/scl/a" .inForce .subClause
                      (.node "art/61/cl/2" .inForce .clause .leaf .leaf)
                      (.node "art/61/cl/2/scl/b" .inForce .subClause .leaf .leaf))
                    (.node "art/62" .inForce .article
                      (.node "art/61/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/64" .inForce .article
                    (.node "art/63" .inForce .article
                      (.node "art/62/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/65" .inForce .article
                      (.node "art/64/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/66/cl/3" .inForce .clause
                  (.node "art/66" .inForce .article
                    (.node "art/65/cl/3" .inForce .clause
                      (.node "art/65/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/66/cl/2" .inForce .clause
                      (.node "art/66/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/66/cl/3/scl/c" .inForce .subClause
                    (.node "art/66/cl/3/scl/b" .inForce .subClause
                      (.node "art/66/cl/3/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/66/cl/4/expl/1" .inForce .explanation
                      (.node "art/66/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/71" .inForce .article
                (.node "art/68/cl/1" .inForce .clause
                  (.node "art/67/scl/b" .inForce .subClause
                    (.node "art/67/scl/a" .inForce .subClause
                      (.node "art/67/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/68" .inForce .article
                      (.node "art/67/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/7" .inForce .article
                    (.node "art/69" .inForce .article
                      (.node "art/68/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/70" .inForce .article
                      (.node "art/7/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/72/cl/1" .inForce .clause
                  (.node "art/71/cl/3" .inForce .clause
                    (.node "art/71/cl/2" .inForce .clause
                      (.node "art/71/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/72" .inForce .article
                      (.node "art/71/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/72/cl/1/scl/c" .inForce .subClause
                    (.node "art/72/cl/1/scl/b" .inForce .subClause
                      (.node "art/72/cl/1/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/72/cl/3" .inForce .clause
                      (.node "art/72/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))))))
          (.node "art/81/cl/2/scl/a" .inForce .subClause
            (.node "art/77/cl/1" .inForce .clause
              (.node "art/75/cl/1B" .inForce .clause
                (.node "art/74/cl/1" .inForce .clause
                  (.node "art/73/cl/1/scl/b" .inForce .subClause
                    (.node "art/73/cl/1/proviso/1" .inForce .proviso
                      (.node "art/73/cl/1" .inForce .clause .leaf .leaf)
                      (.node "art/73/cl/1/scl/a" .inForce .subClause .leaf .leaf))
                    (.node "art/74" .inForce .article
                      (.node "art/73/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/75" .inForce .article
                    (.node "art/74/cl/2" .inForce .clause
                      (.node "art/74/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "art/75/cl/1A" .inForce .clause
                      (.node "art/75/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))))
                (.node "art/76" .inForce .article
                  (.node "art/75/cl/4" .inForce .clause
                    (.node "art/75/cl/3" .inForce .clause
                      (.node "art/75/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/75/cl/6" .inForce .clause
                      (.node "art/75/cl/5" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/76/cl/3" .inForce .clause
                    (.node "art/76/cl/2" .inForce .clause
                      (.node "art/76/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/77" .inForce .article
                      (.node "art/76/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))))
              (.node "art/80/cl/1/scl/a" .inForce .subClause
                (.node "art/78/scl/b" .inForce .subClause
                  (.node "art/77/cl/4" .inForce .clause
                    (.node "art/77/cl/3" .inForce .clause
                      (.node "art/77/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/78/scl/a" .inForce .subClause
                      (.node "art/78" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/8" .inForce .article
                    (.node "art/79" .inForce .article
                      (.node "art/78/scl/c" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/80/cl/1" .inForce .clause
                      (.node "art/80" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/81" .inForce .article
                  (.node "art/80/cl/3" .inForce .clause
                    (.node "art/80/cl/2" .inForce .clause
                      (.node "art/80/cl/1/scl/b" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/80/cl/5" .inForce .clause
                      (.node "art/80/cl/4" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/81/cl/1/scl/b" .inForce .subClause
                    (.node "art/81/cl/1/scl/a" .inForce .subClause
                      (.node "art/81/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/81/cl/2/proviso/1" .inForce .proviso
                      (.node "art/81/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))))))
            (.node "art/86" .inForce .article
              (.node "art/83/cl/1" .inForce .clause
                (.node "art/82/item/i" .inForce .item
                  (.node "art/81/cl/3/item/ii" .inForce .item
                    (.node "art/81/cl/3" .inForce .clause
                      (.node "art/81/cl/2/scl/b" .inForce .subClause .leaf .leaf)
                      (.node "art/81/cl/3/item/i" .inForce .item .leaf .leaf))
                    (.node "art/82" .inForce .article
                      (.node "art/81/cl/3/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf)))
                  (.node "art/82/proviso/2" .inForce .proviso
                    (.node "art/82/proviso/1" .inForce .proviso
                      (.node "art/82/item/ii" .inForce .item .leaf .leaf)
                      (.leaf))
                    (.node "art/83" .inForce .article
                      (.node "art/82/proviso/3" .inForce .proviso .leaf .leaf)
                      (.leaf))))
                (.node "art/84/scl/c" .inForce .subClause
                  (.node "art/84" .inForce .article
                    (.node "art/83/cl/2/proviso/1" .inForce .proviso
                      (.node "art/83/cl/2" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/84/scl/b" .inForce .subClause
                      (.node "art/84/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))
                  (.node "art/85/cl/2" .inForce .clause
                    (.node "art/85/cl/1" .inForce .clause
                      (.node "art/85" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/85/cl/2/scl/b" .inForce .subClause
                      (.node "art/85/cl/2/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf)))))
              (.node "art/90/proviso/1" .inForce .proviso
                (.node "art/88" .inForce .article
                  (.node "art/87" .inForce .article
                    (.node "art/86/cl/2" .inForce .clause
                      (.node "art/86/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf))
                    (.node "art/87/cl/2" .inForce .clause
                      (.node "art/87/cl/1" .inForce .clause .leaf .leaf)
                      (.leaf)))
                  (.node "art/89/cl/2" .inForce .clause
                    (.node "art/89/cl/1" .inForce .clause
                      (.node "art/89" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/90" .inForce .article
                      (.node "art/9" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "art/91/cl/2" .inForce .clause
                  (.node "art/90/scl/c" .inForce .subClause
                    (.node "art/90/scl/b" .inForce .subClause
                      (.node "art/90/scl/a" .inForce .subClause .leaf .leaf)
                      (.leaf))
                    (.node "art/91/cl/1" .inForce .clause
                      (.node "art/91" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/92/cl/2" .inForce .clause
                    (.node "art/92/cl/1" .inForce .clause
                      (.node "art/92" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/94" .inForce .article
                      (.node "art/93" .inForce .article .leaf .leaf)
                      (.leaf))))))))))
    (.node "sch/7/list/II/entry/42" .inForce .scheduleEntry
      (.node "sch/4/entry/20" .inForce .scheduleEntry
        (.node "sch/1/uts/entry/3" .inForce .scheduleEntry
          (.node "part/XIII" .inForce .part
            (.node "part/IXB" .inForce .part
              (.node "art/98/cl/1" .inForce .clause
                (.node "art/95/cl/2" .inForce .clause
                  (.node "art/94/scl/c" .inForce .subClause
                    (.node "art/94/scl/a" .inForce .subClause
                      (.node "art/94/proviso/2" .inForce .proviso .leaf .leaf)
                      (.node "art/94/scl/b" .inForce .subClause .leaf .leaf))
                    (.node "art/95/cl/1" .inForce .clause
                      (.node "art/95" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "art/96/cl/2" .inForce .clause
                    (.node "art/96/cl/1" .inForce .clause
                      (.node "art/96" .inForce .article .leaf .leaf)
                      (.leaf))
                    (.node "art/98" .inForce .article
                      (.node "art/97" .inForce .article .leaf .leaf)
                      (.leaf))))
                (.node "part/II" .inForce .part
                  (.node "art/98/cl/3" .inForce .clause
                    (.node "art/98/cl/2" .inForce .clause
                      (.node "art/98/cl/1/proviso/1" .inForce .proviso .leaf .leaf)
                      (.leaf))
                    (.node "part/I" .inForce .part
                      (.node "art/99" .inForce .article .leaf .leaf)
                      (.leaf)))
                  (.node "part/IVA" .inForce .part
                    (.node "part/IV" .inForce .part
                      (.node "part/III" .inForce .part .leaf .leaf)
                      (.leaf))
                    (.node "part/IXA" .inForce .part
                      (.node "part/IX" .inForce .part .leaf .leaf)
                      (.leaf)))))
              (.node "part/VI/ch/V" .inForce .chapter
                (.node "part/V/ch/V" .inForce .chapter
                  (.node "part/V/ch/II" .inForce .chapter
                    (.node "part/V/ch/I" .inForce .chapter
                      (.node "part/V" .inForce .part .leaf .leaf)
                      (.leaf))
                    (.node "part/V/ch/IV" .inForce .chapter
                      (.node "part/V/ch/III" .inForce .chapter .leaf .leaf)
                      (.leaf)))
                  (.node "part/VI/ch/II" .inForce .chapter
                    (.node "part/VI/ch/I" .inForce .chapter
                      (.node "part/VI" .inForce .part .leaf .leaf)
                      (.leaf))
                    (.node "part/VI/ch/IV" .inForce .chapter
                      (.node "part/VI/ch/III" .inForce .chapter .leaf .leaf)
                      (.leaf))))
                (.node "part/XI/ch/I" .inForce .chapter
                  (.node "part/VIII" .inForce .part
                    (.node "part/VII" .repealed .part
                      (.node "part/VI/ch/VI" .inForce .chapter .leaf .leaf)
                      (.leaf))
                    (.node "part/XI" .inForce .part
                      (.node "part/X" .inForce .part .leaf .leaf)
                      (.leaf)))
                  (.node "part/XII/ch/I" .inForce .chapter
                    (.node "part/XII" .inForce .part
                      (.node "part/XI/ch/II" .inForce .chapter .leaf .leaf)
                      (.leaf))
                    (.node "part/XII/ch/III" .inForce .chapter
                      (.node "part/XII/ch/II" .inForce .chapter .leaf .leaf)
                      (.leaf))))))
            (.node "sch/1/states/entry/15" .inForce .scheduleEntry
              (.node "part/XVIII" .inForce .part
                (.node "part/XVI" .inForce .part
                  (.node "part/XIVA" .inForce .part
                    (.node "part/XIV/ch/I" .inForce .chapter
                      (.node "part/XIV" .inForce .part .leaf .leaf)
                      (.node "part/XIV/ch/II" .inForce .chapter .leaf .leaf))
                    (.node "part/XV" .inForce .part
                      (.node "part/XIX" .inForce .part .leaf .leaf)
                      (.leaf)))
                  (.node "part/XVII/ch/II" .inForce .chapter
                    (.node "part/XVII/ch/I" .inForce .chapter
                      (.node "part/XVII" .inForce .part .leaf .leaf)
                      (.leaf))
                    (.node "part/XVII/ch/IV" .inForce .chapter
                      (.node "part/XVII/ch/III" .inForce .chapter .leaf .leaf)
                      (.leaf))))
                (.node "sch/1/states/entry/1" .inForce .scheduleEntry
                  (.node "part/XXII" .inForce .part
                    (.node "part/XXI" .inForce .part
                      (.node "part/XX" .inForce .part .leaf .leaf)
                      (.leaf))
                    (.node "sch/1" .inForce .schedule
                      (.node "preamble" .inForce .preamble .leaf .leaf)
                      (.leaf)))
                  (.node "sch/1/states/entry/12" .inForce .scheduleEntry
                    (.node "sch/1/states/entry/11" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/10" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/1/states/entry/14" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/13" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/1/states/entry/26" .inForce .scheduleEntry
                (.node "sch/1/states/entry/20" .inForce .scheduleEntry
                  (.node "sch/1/states/entry/18" .inForce .scheduleEntry
                    (.node "sch/1/states/entry/17" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/16" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/1/states/entry/2" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/19" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/1/states/entry/23" .inForce .scheduleEntry
                    (.node "sch/1/states/entry/22" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/21" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/1/states/entry/25" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/24" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/1/states/entry/6" .inForce .scheduleEntry
                  (.node "sch/1/states/entry/3" .inForce .scheduleEntry
                    (.node "sch/1/states/entry/28" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/27" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/1/states/entry/5" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/4" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/1/states/entry/9" .inForce .scheduleEntry
                    (.node "sch/1/states/entry/8" .inForce .scheduleEntry
                      (.node "sch/1/states/entry/7" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/1/uts/entry/2" .inForce .scheduleEntry
                      (.node "sch/1/uts/entry/1" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))))
          (.node "sch/12/entry/12" .inForce .scheduleEntry
            (.node "sch/11/entry/18" .inForce .scheduleEntry
              (.node "sch/10/para/7" .judiciallyStruckDown .schedulePara
                (.node "sch/10/para/1" .inForce .schedulePara
                  (.node "sch/1/uts/entry/8" .inForce .scheduleEntry
                    (.node "sch/1/uts/entry/6" .inForce .scheduleEntry
                      (.node "sch/1/uts/entry/4" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/1/uts/entry/7" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/10" .inForce .schedule
                      (.node "sch/1/uts/entry/9" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/10/para/4" .inForce .schedulePara
                    (.node "sch/10/para/3" .omitted .schedulePara
                      (.node "sch/10/para/2" .inForce .schedulePara .leaf .leaf)
                      (.leaf))
                    (.node "sch/10/para/6" .inForce .schedulePara
                      (.node "sch/10/para/5" .inForce .schedulePara .leaf .leaf)
                      (.leaf))))
                (.node "sch/11/entry/12" .inForce .scheduleEntry
                  (.node "sch/11/entry/1" .inForce .scheduleEntry
                    (.node "sch/11" .inForce .schedule
                      (.node "sch/10/para/8" .inForce .schedulePara .leaf .leaf)
                      (.leaf))
                    (.node "sch/11/entry/11" .inForce .scheduleEntry
                      (.node "sch/11/entry/10" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/11/entry/15" .inForce .scheduleEntry
                    (.node "sch/11/entry/14" .inForce .scheduleEntry
                      (.node "sch/11/entry/13" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/11/entry/17" .inForce .scheduleEntry
                      (.node "sch/11/entry/16" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/11/entry/29" .inForce .scheduleEntry
                (.node "sch/11/entry/23" .inForce .scheduleEntry
                  (.node "sch/11/entry/20" .inForce .scheduleEntry
                    (.node "sch/11/entry/2" .inForce .scheduleEntry
                      (.node "sch/11/entry/19" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/11/entry/22" .inForce .scheduleEntry
                      (.node "sch/11/entry/21" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/11/entry/26" .inForce .scheduleEntry
                    (.node "sch/11/entry/25" .inForce .scheduleEntry
                      (.node "sch/11/entry/24" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/11/entry/28" .inForce .scheduleEntry
                      (.node "sch/11/entry/27" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/11/entry/8" .inForce .scheduleEntry
                  (.node "sch/11/entry/5" .inForce .scheduleEntry
                    (.node "sch/11/entry/4" .inForce .scheduleEntry
                      (.node "sch/11/entry/3" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/11/entry/7" .inForce .scheduleEntry
                      (.node "sch/11/entry/6" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/12/entry/1" .inForce .scheduleEntry
                    (.node "sch/12" .inForce .schedule
                      (.node "sch/11/entry/9" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/12/entry/11" .inForce .scheduleEntry
                      (.node "sch/12/entry/10" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))))
            (.node "sch/2/part/D/para/9" .inForce .schedulePara
              (.node "sch/12/entry/8" .inForce .scheduleEntry
                (.node "sch/12/entry/2" .inForce .scheduleEntry
                  (.node "sch/12/entry/16" .inForce .scheduleEntry
                    (.node "sch/12/entry/14" .inForce .scheduleEntry
                      (.node "sch/12/entry/13" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/12/entry/15" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/12/entry/18" .inForce .scheduleEntry
                      (.node "sch/12/entry/17" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/12/entry/5" .inForce .scheduleEntry
                    (.node "sch/12/entry/4" .inForce .scheduleEntry
                      (.node "sch/12/entry/3" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/12/entry/7" .inForce .scheduleEntry
                      (.node "sch/12/entry/6" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/2/part/A/para/4" .inForce .schedulePara
                  (.node "sch/2/part/A/para/1" .inForce .schedulePara
                    (.node "sch/2" .inForce .schedule
                      (.node "sch/12/entry/9" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/2/part/A/para/3" .inForce .schedulePara
                      (.node "sch/2/part/A/para/2" .inForce .schedulePara .leaf .leaf)
                      (.leaf)))
                  (.node "sch/2/part/C/para/8" .inForce .schedulePara
                    (.node "sch/2/part/C/para/7" .inForce .schedulePara
                      (.node "sch/2/part/B" .omitted .scheduleSection .leaf .leaf)
                      (.leaf))
                    (.node "sch/2/part/D/para/11" .inForce .schedulePara
                      (.node "sch/2/part/D/para/10" .inForce .schedulePara .leaf .leaf)
                      (.leaf)))))
              (.node "sch/4/entry/1" .inForce .scheduleEntry
                (.node "sch/3/form/IV" .inForce .scheduleForm
                  (.node "sch/3/form/I" .inForce .scheduleForm
                    (.node "sch/3" .inForce .schedule
                      (.node "sch/2/part/E/para/12" .inForce .schedulePara .leaf .leaf)
                      (.leaf))
                    (.node "sch/3/form/III" .inForce .scheduleForm
                      (.node "sch/3/form/II" .inForce .scheduleForm .leaf .leaf)
                      (.leaf)))
                  (.node "sch/3/form/VII" .inForce .scheduleForm
                    (.node "sch/3/form/VI" .inForce .scheduleForm
                      (.node "sch/3/form/V" .inForce .scheduleForm .leaf .leaf)
                      (.leaf))
                    (.node "sch/4" .inForce .schedule
                      (.node "sch/3/form/VIII" .inForce .scheduleForm .leaf .leaf)
                      (.leaf))))
                (.node "sch/4/entry/15" .inForce .scheduleEntry
                  (.node "sch/4/entry/12" .inForce .scheduleEntry
                    (.node "sch/4/entry/11" .inForce .scheduleEntry
                      (.node "sch/4/entry/10" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/4/entry/14" .inForce .scheduleEntry
                      (.node "sch/4/entry/13" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/4/entry/18" .inForce .scheduleEntry
                    (.node "sch/4/entry/17" .inForce .scheduleEntry
                      (.node "sch/4/entry/16" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/4/entry/2" .inForce .scheduleEntry
                      (.node "sch/4/entry/19" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))))))
        (.node "sch/7/list/I/entry/45" .inForce .scheduleEntry
          (.node "sch/6/para/3B" .inForce .schedulePara
            (.node "sch/5/part/C/para/6" .inForce .schedulePara
              (.node "sch/4/entry/4" .inForce .scheduleEntry
                (.node "sch/4/entry/27" .inForce .scheduleEntry
                  (.node "sch/4/entry/24" .inForce .scheduleEntry
                    (.node "sch/4/entry/22" .inForce .scheduleEntry
                      (.node "sch/4/entry/21" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/4/entry/23" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/4/entry/26" .inForce .scheduleEntry
                      (.node "sch/4/entry/25" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/4/entry/3" .inForce .scheduleEntry
                    (.node "sch/4/entry/29" .inForce .scheduleEntry
                      (.node "sch/4/entry/28" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/4/entry/31" .inForce .scheduleEntry
                      (.node "sch/4/entry/30" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/5" .inForce .schedule
                  (.node "sch/4/entry/7" .inForce .scheduleEntry
                    (.node "sch/4/entry/6" .inForce .scheduleEntry
                      (.node "sch/4/entry/5" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/4/entry/9" .inForce .scheduleEntry
                      (.node "sch/4/entry/8" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/5/part/A/para/3" .inForce .schedulePara
                    (.node "sch/5/part/A/para/2" .inForce .schedulePara
                      (.node "sch/5/part/A/para/1" .inForce .schedulePara .leaf .leaf)
                      (.leaf))
                    (.node "sch/5/part/B/para/5" .inForce .schedulePara
                      (.node "sch/5/part/B/para/4" .inForce .schedulePara .leaf .leaf)
                      (.leaf)))))
              (.node "sch/6/para/18" .inForce .schedulePara
                (.node "sch/6/para/12A" .inForce .schedulePara
                  (.node "sch/6/para/1" .inForce .schedulePara
                    (.node "sch/6" .inForce .schedule
                      (.node "sch/5/part/D/para/7" .inForce .schedulePara .leaf .leaf)
                      (.leaf))
                    (.node "sch/6/para/11" .inForce .schedulePara
                      (.node "sch/6/para/10" .inForce .schedulePara .leaf .leaf)
                      (.leaf)))
                  (.node "sch/6/para/13" .inForce .schedulePara
                    (.node "sch/6/para/12B" .inForce .schedulePara
                      (.node "sch/6/para/12AA" .inForce .schedulePara .leaf .leaf)
                      (.leaf))
                    (.node "sch/6/para/17" .inForce .schedulePara
                      (.node "sch/6/para/16" .inForce .schedulePara .leaf .leaf)
                      (.leaf))))
                (.node "sch/6/para/20BB" .inForce .schedulePara
                  (.node "sch/6/para/20" .inForce .schedulePara
                    (.node "sch/6/para/2" .inForce .schedulePara
                      (.node "sch/6/para/19" .inForce .schedulePara .leaf .leaf)
                      (.leaf))
                    (.node "sch/6/para/20BA" .inForce .schedulePara
                      (.node "sch/6/para/20B" .inForce .schedulePara .leaf .leaf)
                      (.leaf)))
                  (.node "sch/6/para/22" .inForce .schedulePara
                    (.node "sch/6/para/21" .inForce .schedulePara
                      (.node "sch/6/para/20C" .inForce .schedulePara .leaf .leaf)
                      (.leaf))
                    (.node "sch/6/para/3" .inForce .schedulePara
                      (.node "sch/6/para/23" .inForce .schedulePara .leaf .leaf)
                      (.leaf))))))
            (.node "sch/7/list/I/entry/24" .inForce .scheduleEntry
              (.node "sch/7/list/I/entry/13" .inForce .scheduleEntry
                (.node "sch/7" .inForce .schedule
                  (.node "sch/6/para/7" .inForce .schedulePara
                    (.node "sch/6/para/5" .inForce .schedulePara
                      (.node "sch/6/para/4" .inForce .schedulePara .leaf .leaf)
                      (.node "sch/6/para/6" .inForce .schedulePara .leaf .leaf))
                    (.node "sch/6/para/9" .inForce .schedulePara
                      (.node "sch/6/para/8" .inForce .schedulePara .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/10" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/1" .inForce .scheduleEntry
                      (.node "sch/7/list/I" .inForce .scheduleSection .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/12" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/11" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/I/entry/19" .inForce .scheduleEntry
                  (.node "sch/7/list/I/entry/16" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/15" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/14" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/18" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/17" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/21" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/20" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/2" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/23" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/22" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/7/list/I/entry/34" .inForce .scheduleEntry
                (.node "sch/7/list/I/entry/2A" .inForce .scheduleEntry
                  (.node "sch/7/list/I/entry/27" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/26" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/25" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/29" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/28" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/31" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/30" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/3" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/33" .omitted .scheduleEntry
                      (.node "sch/7/list/I/entry/32" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/I/entry/4" .inForce .scheduleEntry
                  (.node "sch/7/list/I/entry/37" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/36" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/35" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/39" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/38" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/42" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/41" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/40" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/44" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/43" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))))
          (.node "sch/7/list/I/entry/9" .inForce .scheduleEntry
            (.node "sch/7/list/I/entry/68" .inForce .scheduleEntry
              (.node "sch/7/list/I/entry/57" .inForce .scheduleEntry
                (.node "sch/7/list/I/entry/51" .inForce .scheduleEntry
                  (.node "sch/7/list/I/entry/49" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/47" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/46" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/7/list/I/entry/48" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/7/list/I/entry/50" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/5" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/54" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/53" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/52" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/56" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/55" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/I/entry/62" .inForce .scheduleEntry
                  (.node "sch/7/list/I/entry/6" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/59" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/58" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/61" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/60" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/65" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/64" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/63" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/67" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/66" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/7/list/I/entry/79" .inForce .scheduleEntry
                (.node "sch/7/list/I/entry/73" .inForce .scheduleEntry
                  (.node "sch/7/list/I/entry/70" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/7" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/69" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/72" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/71" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/76" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/75" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/74" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/78" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/77" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/I/entry/84" .inForce .scheduleEntry
                  (.node "sch/7/list/I/entry/81" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/80" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/8" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/83" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/82" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/87" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/86" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/85" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/I/entry/89" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/88" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))))
            (.node "sch/7/list/II/entry/20" .omitted .scheduleEntry
              (.node "sch/7/list/II/entry/1" .inForce .scheduleEntry
                (.node "sch/7/list/I/entry/93" .inForce .scheduleEntry
                  (.node "sch/7/list/I/entry/92A" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/91" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/90" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/7/list/I/entry/92" .omitted .scheduleEntry .leaf .leaf))
                    (.node "sch/7/list/I/entry/92C" .omitted .scheduleEntry
                      (.node "sch/7/list/I/entry/92B" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/I/entry/96" .inForce .scheduleEntry
                    (.node "sch/7/list/I/entry/95" .inForce .scheduleEntry
                      (.node "sch/7/list/I/entry/94" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II" .inForce .scheduleSection
                      (.node "sch/7/list/I/entry/97" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/II/entry/15" .inForce .scheduleEntry
                  (.node "sch/7/list/II/entry/12" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/11" .omitted .scheduleEntry
                      (.node "sch/7/list/II/entry/10" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/14" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/13" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/II/entry/18" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/17" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/16" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/2" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/19" .omitted .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/7/list/II/entry/31" .inForce .scheduleEntry
                (.node "sch/7/list/II/entry/26" .inForce .scheduleEntry
                  (.node "sch/7/list/II/entry/23" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/22" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/21" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/25" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/24" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/II/entry/29" .omitted .scheduleEntry
                    (.node "sch/7/list/II/entry/28" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/27" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/30" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/3" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/II/entry/37" .inForce .scheduleEntry
                  (.node "sch/7/list/II/entry/34" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/33" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/32" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/36" .omitted .scheduleEntry
                      (.node "sch/7/list/II/entry/35" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/II/entry/4" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/39" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/38" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/41" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/40" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))))))
      (.node "sch/9/entry/18" .inForce .scheduleEntry
        (.node "sch/8/entry/22" .inForce .scheduleEntry
          (.node "sch/7/list/III/entry/22" .inForce .scheduleEntry
            (.node "sch/7/list/II/entry/65" .inForce .scheduleEntry
              (.node "sch/7/list/II/entry/54" .inForce .scheduleEntry
                (.node "sch/7/list/II/entry/49" .inForce .scheduleEntry
                  (.node "sch/7/list/II/entry/46" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/44" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/43" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/7/list/II/entry/45" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/7/list/II/entry/48" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/47" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/II/entry/51" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/50" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/5" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/53" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/52" .omitted .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/II/entry/6" .inForce .scheduleEntry
                  (.node "sch/7/list/II/entry/57" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/56" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/55" .omitted .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/59" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/58" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/II/entry/62" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/61" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/60" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/II/entry/64" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/63" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/7/list/III/entry/14" .inForce .scheduleEntry
                (.node "sch/7/list/III/entry/1" .inForce .scheduleEntry
                  (.node "sch/7/list/II/entry/8" .inForce .scheduleEntry
                    (.node "sch/7/list/II/entry/7" .inForce .scheduleEntry
                      (.node "sch/7/list/II/entry/66" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/III" .inForce .scheduleSection
                      (.node "sch/7/list/II/entry/9" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/III/entry/11A" .inForce .scheduleEntry
                    (.node "sch/7/list/III/entry/11" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/10" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/III/entry/13" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/12" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/III/entry/18" .inForce .scheduleEntry
                  (.node "sch/7/list/III/entry/17" .inForce .scheduleEntry
                    (.node "sch/7/list/III/entry/16" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/15" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/III/entry/17B" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/17A" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/III/entry/20" .inForce .scheduleEntry
                    (.node "sch/7/list/III/entry/2" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/19" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/III/entry/21" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/20A" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))))
            (.node "sch/7/list/III/entry/44" .inForce .scheduleEntry
              (.node "sch/7/list/III/entry/33A" .inForce .scheduleEntry
                (.node "sch/7/list/III/entry/29" .inForce .scheduleEntry
                  (.node "sch/7/list/III/entry/26" .inForce .scheduleEntry
                    (.node "sch/7/list/III/entry/24" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/23" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/7/list/III/entry/25" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/7/list/III/entry/28" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/27" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/III/entry/31" .inForce .scheduleEntry
                    (.node "sch/7/list/III/entry/30" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/3" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/III/entry/33" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/32" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/7/list/III/entry/39" .inForce .scheduleEntry
                  (.node "sch/7/list/III/entry/36" .inForce .scheduleEntry
                    (.node "sch/7/list/III/entry/35" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/34" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/III/entry/38" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/37" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/7/list/III/entry/41" .inForce .scheduleEntry
                    (.node "sch/7/list/III/entry/40" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/4" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/III/entry/43" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/42" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/8/entry/11" .inForce .scheduleEntry
                (.node "sch/7/list/III/entry/7" .inForce .scheduleEntry
                  (.node "sch/7/list/III/entry/47" .inForce .scheduleEntry
                    (.node "sch/7/list/III/entry/46" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/45" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/7/list/III/entry/6" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/5" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/8" .inForce .schedule
                    (.node "sch/7/list/III/entry/9" .inForce .scheduleEntry
                      (.node "sch/7/list/III/entry/8" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/8/entry/10" .inForce .scheduleEntry
                      (.node "sch/8/entry/1" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/8/entry/17" .inForce .scheduleEntry
                  (.node "sch/8/entry/14" .inForce .scheduleEntry
                    (.node "sch/8/entry/13" .inForce .scheduleEntry
                      (.node "sch/8/entry/12" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/8/entry/16" .inForce .scheduleEntry
                      (.node "sch/8/entry/15" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/8/entry/2" .inForce .scheduleEntry
                    (.node "sch/8/entry/19" .inForce .scheduleEntry
                      (.node "sch/8/entry/18" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/8/entry/21" .inForce .scheduleEntry
                      (.node "sch/8/entry/20" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))))
          (.node "sch/9/entry/135" .inForce .scheduleEntry
            (.node "sch/9/entry/113" .inForce .scheduleEntry
              (.node "sch/9/entry/102" .inForce .scheduleEntry
                (.node "sch/8/entry/9" .inForce .scheduleEntry
                  (.node "sch/8/entry/6" .inForce .scheduleEntry
                    (.node "sch/8/entry/4" .inForce .scheduleEntry
                      (.node "sch/8/entry/3" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/8/entry/5" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/8/entry/8" .inForce .scheduleEntry
                      (.node "sch/8/entry/7" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/10" .inForce .scheduleEntry
                    (.node "sch/9/entry/1" .inForce .scheduleEntry
                      (.node "sch/9" .inForce .schedule .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/101" .inForce .scheduleEntry
                      (.node "sch/9/entry/100" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/108" .inForce .scheduleEntry
                  (.node "sch/9/entry/105" .inForce .scheduleEntry
                    (.node "sch/9/entry/104" .inForce .scheduleEntry
                      (.node "sch/9/entry/103" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/107" .inForce .scheduleEntry
                      (.node "sch/9/entry/106" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/110" .inForce .scheduleEntry
                    (.node "sch/9/entry/11" .inForce .scheduleEntry
                      (.node "sch/9/entry/109" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/112" .inForce .scheduleEntry
                      (.node "sch/9/entry/111" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/9/entry/124" .inForce .scheduleEntry
                (.node "sch/9/entry/119" .inForce .scheduleEntry
                  (.node "sch/9/entry/116" .inForce .scheduleEntry
                    (.node "sch/9/entry/115" .inForce .scheduleEntry
                      (.node "sch/9/entry/114" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/118" .inForce .scheduleEntry
                      (.node "sch/9/entry/117" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/121" .inForce .scheduleEntry
                    (.node "sch/9/entry/120" .inForce .scheduleEntry
                      (.node "sch/9/entry/12" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/123" .inForce .scheduleEntry
                      (.node "sch/9/entry/122" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/13" .inForce .scheduleEntry
                  (.node "sch/9/entry/127" .inForce .scheduleEntry
                    (.node "sch/9/entry/126" .inForce .scheduleEntry
                      (.node "sch/9/entry/125" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/129" .inForce .scheduleEntry
                      (.node "sch/9/entry/128" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/132" .inForce .scheduleEntry
                    (.node "sch/9/entry/131" .inForce .scheduleEntry
                      (.node "sch/9/entry/130" .omitted .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/134" .inForce .scheduleEntry
                      (.node "sch/9/entry/133" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))))
            (.node "sch/9/entry/158" .inForce .scheduleEntry
              (.node "sch/9/entry/147" .inForce .scheduleEntry
                (.node "sch/9/entry/141" .inForce .scheduleEntry
                  (.node "sch/9/entry/139" .inForce .scheduleEntry
                    (.node "sch/9/entry/137" .inForce .scheduleEntry
                      (.node "sch/9/entry/136" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/9/entry/138" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/9/entry/140" .inForce .scheduleEntry
                      (.node "sch/9/entry/14" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/144" .inForce .scheduleEntry
                    (.node "sch/9/entry/143" .inForce .scheduleEntry
                      (.node "sch/9/entry/142" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/146" .inForce .scheduleEntry
                      (.node "sch/9/entry/145" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/152" .inForce .scheduleEntry
                  (.node "sch/9/entry/15" .inForce .scheduleEntry
                    (.node "sch/9/entry/149" .inForce .scheduleEntry
                      (.node "sch/9/entry/148" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/151" .inForce .scheduleEntry
                      (.node "sch/9/entry/150" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/155" .inForce .scheduleEntry
                    (.node "sch/9/entry/154" .inForce .scheduleEntry
                      (.node "sch/9/entry/153" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/157" .inForce .scheduleEntry
                      (.node "sch/9/entry/156" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/9/entry/169" .inForce .scheduleEntry
                (.node "sch/9/entry/163" .inForce .scheduleEntry
                  (.node "sch/9/entry/160" .inForce .scheduleEntry
                    (.node "sch/9/entry/16" .inForce .scheduleEntry
                      (.node "sch/9/entry/159" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/162" .inForce .scheduleEntry
                      (.node "sch/9/entry/161" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/166" .inForce .scheduleEntry
                    (.node "sch/9/entry/165" .inForce .scheduleEntry
                      (.node "sch/9/entry/164" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/168" .inForce .scheduleEntry
                      (.node "sch/9/entry/167" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/174" .inForce .scheduleEntry
                  (.node "sch/9/entry/171" .inForce .scheduleEntry
                    (.node "sch/9/entry/170" .inForce .scheduleEntry
                      (.node "sch/9/entry/17" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/173" .inForce .scheduleEntry
                      (.node "sch/9/entry/172" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/177" .inForce .scheduleEntry
                    (.node "sch/9/entry/176" .inForce .scheduleEntry
                      (.node "sch/9/entry/175" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/179" .inForce .scheduleEntry
                      (.node "sch/9/entry/178" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))))))
        (.node "sch/9/entry/267" .inForce .scheduleEntry
          (.node "sch/9/entry/223" .inForce .scheduleEntry
            (.node "sch/9/entry/201" .inForce .scheduleEntry
              (.node "sch/9/entry/191" .inForce .scheduleEntry
                (.node "sch/9/entry/186" .inForce .scheduleEntry
                  (.node "sch/9/entry/183" .inForce .scheduleEntry
                    (.node "sch/9/entry/181" .inForce .scheduleEntry
                      (.node "sch/9/entry/180" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/9/entry/182" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/9/entry/185" .inForce .scheduleEntry
                      (.node "sch/9/entry/184" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/189" .inForce .scheduleEntry
                    (.node "sch/9/entry/188" .inForce .scheduleEntry
                      (.node "sch/9/entry/187" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/190" .inForce .scheduleEntry
                      (.node "sch/9/entry/19" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/197" .inForce .scheduleEntry
                  (.node "sch/9/entry/194" .inForce .scheduleEntry
                    (.node "sch/9/entry/193" .inForce .scheduleEntry
                      (.node "sch/9/entry/192" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/196" .inForce .scheduleEntry
                      (.node "sch/9/entry/195" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/2" .inForce .scheduleEntry
                    (.node "sch/9/entry/199" .inForce .scheduleEntry
                      (.node "sch/9/entry/198" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/200" .inForce .scheduleEntry
                      (.node "sch/9/entry/20" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/9/entry/212" .inForce .scheduleEntry
                (.node "sch/9/entry/207" .inForce .scheduleEntry
                  (.node "sch/9/entry/204" .inForce .scheduleEntry
                    (.node "sch/9/entry/203" .inForce .scheduleEntry
                      (.node "sch/9/entry/202" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/206" .inForce .scheduleEntry
                      (.node "sch/9/entry/205" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/21" .inForce .scheduleEntry
                    (.node "sch/9/entry/209" .inForce .scheduleEntry
                      (.node "sch/9/entry/208" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/211" .inForce .scheduleEntry
                      (.node "sch/9/entry/210" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/218" .inForce .scheduleEntry
                  (.node "sch/9/entry/215" .inForce .scheduleEntry
                    (.node "sch/9/entry/214" .inForce .scheduleEntry
                      (.node "sch/9/entry/213" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/217" .inForce .scheduleEntry
                      (.node "sch/9/entry/216" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/220" .inForce .scheduleEntry
                    (.node "sch/9/entry/22" .inForce .scheduleEntry
                      (.node "sch/9/entry/219" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/222" .inForce .scheduleEntry
                      (.node "sch/9/entry/221" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))))
            (.node "sch/9/entry/246" .inForce .scheduleEntry
              (.node "sch/9/entry/235" .inForce .scheduleEntry
                (.node "sch/9/entry/23" .inForce .scheduleEntry
                  (.node "sch/9/entry/227" .inForce .scheduleEntry
                    (.node "sch/9/entry/225" .inForce .scheduleEntry
                      (.node "sch/9/entry/224" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/9/entry/226" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/9/entry/229" .inForce .scheduleEntry
                      (.node "sch/9/entry/228" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/232" .inForce .scheduleEntry
                    (.node "sch/9/entry/231" .inForce .scheduleEntry
                      (.node "sch/9/entry/230" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/234" .inForce .scheduleEntry
                      (.node "sch/9/entry/233" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/240" .inForce .scheduleEntry
                  (.node "sch/9/entry/238" .inForce .scheduleEntry
                    (.node "sch/9/entry/237" .inForce .scheduleEntry
                      (.node "sch/9/entry/236" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/24" .inForce .scheduleEntry
                      (.node "sch/9/entry/239" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/243" .inForce .scheduleEntry
                    (.node "sch/9/entry/242" .inForce .scheduleEntry
                      (.node "sch/9/entry/241" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/245" .inForce .scheduleEntry
                      (.node "sch/9/entry/244" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/9/entry/257" .inForce .scheduleEntry
                (.node "sch/9/entry/251" .inForce .scheduleEntry
                  (.node "sch/9/entry/249" .inForce .scheduleEntry
                    (.node "sch/9/entry/248" .inForce .scheduleEntry
                      (.node "sch/9/entry/247" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/250" .inForce .scheduleEntry
                      (.node "sch/9/entry/25" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/254" .inForce .scheduleEntry
                    (.node "sch/9/entry/253" .inForce .scheduleEntry
                      (.node "sch/9/entry/252" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/256" .inForce .scheduleEntry
                      (.node "sch/9/entry/255" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/261" .inForce .scheduleEntry
                  (.node "sch/9/entry/259" .inForce .scheduleEntry
                    (.node "sch/9/entry/258" .inForce .scheduleEntry
                      (.node "sch/9/entry/257A" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/260" .inForce .scheduleEntry
                      (.node "sch/9/entry/26" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/264" .inForce .scheduleEntry
                    (.node "sch/9/entry/263" .inForce .scheduleEntry
                      (.node "sch/9/entry/262" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/266" .inForce .scheduleEntry
                      (.node "sch/9/entry/265" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))))
          (.node "sch/9/entry/55" .inForce .scheduleEntry
            (.node "sch/9/entry/33" .inForce .scheduleEntry
              (.node "sch/9/entry/279" .inForce .scheduleEntry
                (.node "sch/9/entry/273" .inForce .scheduleEntry
                  (.node "sch/9/entry/270" .inForce .scheduleEntry
                    (.node "sch/9/entry/269" .inForce .scheduleEntry
                      (.node "sch/9/entry/268" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/9/entry/27" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/9/entry/272" .inForce .scheduleEntry
                      (.node "sch/9/entry/271" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/276" .inForce .scheduleEntry
                    (.node "sch/9/entry/275" .inForce .scheduleEntry
                      (.node "sch/9/entry/274" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/278" .inForce .scheduleEntry
                      (.node "sch/9/entry/277" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/284" .inForce .scheduleEntry
                  (.node "sch/9/entry/281" .inForce .scheduleEntry
                    (.node "sch/9/entry/280" .inForce .scheduleEntry
                      (.node "sch/9/entry/28" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/283" .inForce .scheduleEntry
                      (.node "sch/9/entry/282" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/30" .inForce .scheduleEntry
                    (.node "sch/9/entry/3" .inForce .scheduleEntry
                      (.node "sch/9/entry/29" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/32" .inForce .scheduleEntry
                      (.node "sch/9/entry/31" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/9/entry/44" .inForce .scheduleEntry
                (.node "sch/9/entry/39" .inForce .scheduleEntry
                  (.node "sch/9/entry/36" .inForce .scheduleEntry
                    (.node "sch/9/entry/35" .inForce .scheduleEntry
                      (.node "sch/9/entry/34" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/38" .inForce .scheduleEntry
                      (.node "sch/9/entry/37" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/41" .inForce .scheduleEntry
                    (.node "sch/9/entry/40" .inForce .scheduleEntry
                      (.node "sch/9/entry/4" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/43" .inForce .scheduleEntry
                      (.node "sch/9/entry/42" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/5" .inForce .scheduleEntry
                  (.node "sch/9/entry/47" .inForce .scheduleEntry
                    (.node "sch/9/entry/46" .inForce .scheduleEntry
                      (.node "sch/9/entry/45" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/49" .inForce .scheduleEntry
                      (.node "sch/9/entry/48" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/52" .inForce .scheduleEntry
                    (.node "sch/9/entry/51" .inForce .scheduleEntry
                      (.node "sch/9/entry/50" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/54" .inForce .scheduleEntry
                      (.node "sch/9/entry/53" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))))
            (.node "sch/9/entry/78" .inForce .scheduleEntry
              (.node "sch/9/entry/67" .inForce .scheduleEntry
                (.node "sch/9/entry/61" .inForce .scheduleEntry
                  (.node "sch/9/entry/59" .inForce .scheduleEntry
                    (.node "sch/9/entry/57" .inForce .scheduleEntry
                      (.node "sch/9/entry/56" .inForce .scheduleEntry .leaf .leaf)
                      (.node "sch/9/entry/58" .inForce .scheduleEntry .leaf .leaf))
                    (.node "sch/9/entry/60" .inForce .scheduleEntry
                      (.node "sch/9/entry/6" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/64" .inForce .scheduleEntry
                    (.node "sch/9/entry/63" .inForce .scheduleEntry
                      (.node "sch/9/entry/62" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/66" .inForce .scheduleEntry
                      (.node "sch/9/entry/65" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/72" .inForce .scheduleEntry
                  (.node "sch/9/entry/7" .inForce .scheduleEntry
                    (.node "sch/9/entry/69" .inForce .scheduleEntry
                      (.node "sch/9/entry/68" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/71" .inForce .scheduleEntry
                      (.node "sch/9/entry/70" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/75" .inForce .scheduleEntry
                    (.node "sch/9/entry/74" .inForce .scheduleEntry
                      (.node "sch/9/entry/73" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/77" .inForce .scheduleEntry
                      (.node "sch/9/entry/76" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))
              (.node "sch/9/entry/89" .inForce .scheduleEntry
                (.node "sch/9/entry/83" .inForce .scheduleEntry
                  (.node "sch/9/entry/80" .inForce .scheduleEntry
                    (.node "sch/9/entry/8" .inForce .scheduleEntry
                      (.node "sch/9/entry/79" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/82" .inForce .scheduleEntry
                      (.node "sch/9/entry/81" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/86" .inForce .scheduleEntry
                    (.node "sch/9/entry/85" .inForce .scheduleEntry
                      (.node "sch/9/entry/84" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/88" .inForce .scheduleEntry
                      (.node "sch/9/entry/87" .omitted .scheduleEntry .leaf .leaf)
                      (.leaf))))
                (.node "sch/9/entry/94" .inForce .scheduleEntry
                  (.node "sch/9/entry/91" .inForce .scheduleEntry
                    (.node "sch/9/entry/90" .inForce .scheduleEntry
                      (.node "sch/9/entry/9" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/93" .inForce .scheduleEntry
                      (.node "sch/9/entry/92" .omitted .scheduleEntry .leaf .leaf)
                      (.leaf)))
                  (.node "sch/9/entry/97" .inForce .scheduleEntry
                    (.node "sch/9/entry/96" .inForce .scheduleEntry
                      (.node "sch/9/entry/95" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf))
                    (.node "sch/9/entry/99" .inForce .scheduleEntry
                      (.node "sch/9/entry/98" .inForce .scheduleEntry .leaf .leaf)
                      (.leaf)))))))))))

theorem constitutionIndex_size : constitutionIndex.size = 3137 := by rfl

end IndConst

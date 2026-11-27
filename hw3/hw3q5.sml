fun foldl3 f1 f2 f3 acc [] = acc
    | foldl3 f1 f2 f3 acc (x::xs) = foldl3 f2 f3 f1 (f1(x, acc)) xs;

fun listprod xs n = 
    let 
        fun prod [] = 1
            | prod (y::ys) = y * prod(ys)
    in 
        prod xs = n
    end;

fun isprod n = fn xs => listprod xs n;

(* this function generalize to using result after testf function to map value to different functions f and g *)

fun transform testf f g xs = map(fn x => if testf x then f x else g x) xs;

fun max_profit [] = 0
    | max_profit (money :: moneylist) =  
        let
            val skip = max_profit(moneylist)
            val take = money + max_profit(if length moneylist < 2 then [] else List.drop (moneylist, 2))
        in
            Int.max (skip, take)
        end; 

fun filteropt [] = []
    | filteropt (opt::optlist) = 
        case opt of
            SOME v => v::filteropt(optlist)
          | NONE => filteropt(optlist);


fun bind x f = 
    case x of
        SOME v => f v
      | NONE => NONE;

fun funcmap selectf flist xs = 
    let
        fun pick v = bind (selectf v) (fn i => if i >= 1 andalso i <= length flist
                                       then SOME ((List.nth (flist, i - 1)) v)
                                       else NONE)    
    in
        filteropt (map pick xs)
    end;

fun lookup eqfn [] query = NONE 
    | lookup eqfn ((key, value) :: dict) query = 
        if eqfn (key, query)
        then SOME (value)
        else lookup eqfn dict query;


fun merge cfn ls1 [] = ls1
    | merge cfn [] ls2 = ls2
    | merge cfn (x::ls1) (y::ls2) = 
        if cfn (y, x)
        then y :: merge cfn (x::ls1) ls2
        else x :: merge cfn ls1 (y::ls2);
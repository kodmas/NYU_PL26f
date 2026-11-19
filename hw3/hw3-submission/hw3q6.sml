signature CSLIST =
    sig
    type cslist
    exception NoItemToRemove
    val empty : int -> cslist
    val insert : int * cslist -> cslist
    val remove : cslist -> int * cslist (* Raises NoItemToRemove if list is empty *)
    val skip : cslist -> cslist
    val isEmpty : cslist -> bool * cslist
end


structure CSList : CSLIST =
struct
    type cslist = int * (int list) list;
    exception NoItemToRemove;
    exception InvalidSize;
    fun empty n =
        let
            fun mk 0 = []
                | mk k = [] :: mk (k - 1)
        in
            if n < 0 then raise InvalidSize else (0, mk n)
        end 
     fun insert (x, (cur, lists)) =
        let
            fun ins [] = [x]
                | ins (y :: ys) = if x < y then x :: y :: ys else y :: ins ys
            val updated = List.mapi (fn (i, l) => if i = cur then ins l else l) lists
        in
            ((cur + 1) mod (length lists), updated)
        end
    fun remove (cur, lists) = 
        let
            fun rem [] = raise NoItemToRemove
                | rem [x] = (x, [])
                | rem (x::xs) = 
                    let 
                        val (m, rest) = rem xs 
                    in 
                        (m, x::rest)
                    end
            val (largest, shorter) = rem (List.nth (lists, cur))
            val updated = List.mapi (fn (i, l) => if i = cur then shorter else l) lists
        in
            (largest, ((cur + 1) mod (length lists), updated))
        end
    fun skip (cur, lists) = ((cur + 1) mod (length lists), lists);
    fun isEmpty (cur, lists) = (null (List.nth (lists, cur)), ((cur + 1) mod (length lists), lists)); 
end;


signature TOTALORDER =
    sig
    type element
    val lt : element * element -> bool
end;

functor MakeCSList (T : TOTALORDER) =
struct
  type cslist = int * (T.element list) list
  exception NoItemToRemove
  exception InvalidSize

  fun empty n =
    let
      fun mk 0 = []
        | mk k = [] :: mk (k - 1)
    in
      if n < 0 then raise InvalidSize else (0, mk n)
    end

  fun insert (x, (cur, lists)) =
    let
      fun ins [] = [x]
        | ins (y :: ys) = if T.lt (x, y) then x :: y :: ys else y :: ins ys
      val updated = List.mapi (fn (i, l) => if i = cur then ins l else l) lists
    in
      ((cur + 1) mod (length lists), updated)
    end

  fun remove (cur, lists) =
    let
      fun rem [] = raise NoItemToRemove
        | rem [x] = (x, [])
        | rem (x :: xs) =
            let val (m, rest) = rem xs in (m, x :: rest) end
      val (largest, shorter) = rem (List.nth (lists, cur))
      val updated = List.mapi (fn (i, l) => if i = cur then shorter else l) lists
    in
      (largest, ((cur + 1) mod (length lists), updated))
    end

  fun skip (cur, lists) = ((cur + 1) mod (length lists), lists)

  fun isEmpty (cur, lists) =
    (null (List.nth (lists, cur)), ((cur + 1) mod (length lists), lists))
end;
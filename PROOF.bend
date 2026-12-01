import Base
import ./LAWS.bend as Laws
import ./day_01/main.bend as Day01

def add_zero(+a: Nat) -> {Nat.add(a, 0n) == a : Nat}:
  match a:
    case 0n:
      {==}
    case 1n+p:
      %add_zero(p) : {1n+Nat.add(p, 0n) == 1n+_ : Nat}
      {==}

def add_assoc(+a: Nat, +b: Nat, +c: Nat) ->
  {Nat.add(Nat.add(a, b), c) == Nat.add(a, Nat.add(b, c)) : Nat}:
  match a:
    case 0n:
      {==}
    case 1n+p:
      %add_assoc(p, b, c) : {1n+Nat.add(Nat.add(p, b), c) == 1n+_ : Nat}
      {==}

def Laws.merged_lookup_equals_initial_count_plus_matching_counts(entries, counts, query, updates):
  match entries:
    case Nil{}:
      Equal.sym(Nat, Nat.add(Laws.frequency_at(counts, query), 0n),
        Laws.frequency_at(counts, query), add_zero(Laws.frequency_at(counts, query)))
    case (+key, +amount) <> +rest:
      (update, remaining_updates) = updates
      +next = Day01.add_frequency(key, amount, counts)
      +before = Laws.frequency_at(counts, query)
      +added = Laws.contribution(String.eq(key, query), amount)
      +remaining = Laws.matching_counts(rest, query)
      next_count = Laws.frequency_at(next, query)
      Equal.trans(Nat,
        Laws.frequency_at(Day01.merge_frequencies(rest, next), query),
        Nat.add(next_count, remaining),
        Nat.add(before, Nat.add(added, remaining)),
        Laws.merged_lookup_equals_initial_count_plus_matching_counts(rest, next, query, remaining_updates),
        (%Equal.sym(Nat, next_count, Nat.add(before, added), update) :
          {Nat.add(_, remaining) == Nat.add(before, Nat.add(added, remaining)) : Nat};
          add_assoc(before, added, remaining)))

def Laws.merging_singletons_at_key_2_sums_their_counts(left, right):
  {==}

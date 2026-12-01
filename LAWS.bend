import Base
import ./day_01/main.bend as Day01

def lookup_count(result: Map<&2, Nat> & Nat) -> Nat:
  (_, count) = result
  count

def frequency_at(counts: Map<&2, Nat>, key: String) -> Nat:
  lookup_count(Map.get(Nat, 0n, counts, key))

def contribution(equal: Bool, count: Nat) -> Nat:
  match equal:
    case True{}:
      count
    case False{}:
      0n

def matching_counts(entries: List<&2, Sigma<&2, &2, String, _ => Nat>>, +query: String) -> Nat:
  match entries:
    case Nil{}:
      0n
    case (key, count) <> rest:
      Nat.add(contribution(String.eq(key, query), count), matching_counts(rest, query))

# The induction relies on this lookup contract for each update to the Base map.
def UpdateContract(+key: String, +amount: Nat, +counts: Map<&2, Nat>, +query: String) -> Type:
  {frequency_at(Day01.add_frequency(key, amount, counts), query) ==
   Nat.add(frequency_at(counts, query), contribution(String.eq(key, query), amount)) : Nat}

def MergeUpdates(entries: List<&2, Sigma<&2, &2, String, _ => Nat>>, +counts: Map<&2, Nat>, +query: String) -> Type:
  match entries:
    case Nil{}:
      Unit
    case (+key, +amount) <> rest:
      UpdateContract(key, amount, counts, query) &
        MergeUpdates(rest, Day01.add_frequency(key, amount, counts), query)

law merged_lookup_equals_initial_count_plus_matching_counts:
  for +entries: List<&2, Sigma<&2, &2, String, _ => Nat>>
  for +counts: Map<&2, Nat>
  for +query: String
  for updates: MergeUpdates(entries, counts, query)
  {frequency_at(Day01.merge_frequencies(entries, counts), query) ==
   Nat.add(frequency_at(counts, query), matching_counts(entries, query)) : Nat}

# This checks the real Base.Map implementation for a key present on both sides.
law merging_singletons_at_key_2_sums_their_counts:
  for +left: Nat
  for +right: Nat
  {frequency_at(Day01.merge_frequencies(
     Map.to_list(&2, Nat, Map.set(&2, Nat, Map.new(&2, Nat), "2", right)),
     Map.set(&2, Nat, Map.new(&2, Nat), "2", left)), "2") ==
   Nat.add(left, right) : Nat}

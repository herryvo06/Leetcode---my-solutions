class Solution:
    def combinationSum(self, candidates: list[int], target: int) -> list[list[int]]:
        results = []
        # Sorting allows us to stop early when a candidate exceeds the remaining target
        candidates.sort()

        def backtrack(remaining: int, start_index: int, current_path: list[int]):
            # Base case: exact target reached
            if remaining == 0:
                results.append(list(current_path))
                return

            for i in range(start_index, len(candidates)):
                num = candidates[i]
                
                # Pruning: since candidates is sorted, no subsequent numbers will fit
                if num > remaining:
                    break
                
                # Choose the candidate
                current_path.append(num)
                
                # Pass `i` (not `i + 1`) because the same number can be reused
                backtrack(remaining - num, i, current_path)
                
                # Undo the choice (backtrack) to explore the next candidate
                current_path.pop()

        backtrack(target, 0, [])
        return results
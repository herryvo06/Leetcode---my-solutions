class Solution:
    def canJump(self, nums: list[int]) -> bool:
        max_reach = 0
        last_index = len(nums) - 1
        
        for i, jump in enumerate(nums):
            # If the current index is beyond our farthest reachable index
            if i > max_reach:
                return False
            
            # Update the farthest index we can reach
            max_reach = max(max_reach, i + jump)
            
            # Early exit if we can already reach the end
            if max_reach >= last_index:
                return True
                
        return True
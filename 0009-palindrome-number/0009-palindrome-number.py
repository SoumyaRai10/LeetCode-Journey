class Solution:
    def isPalindrome(self, n: int) -> bool:
        if n<0:
            return False
        x=n
        rev = 0
        while n>0:
            r = n%10
            n//=10
            rev = (rev*10)+r
        return rev==x

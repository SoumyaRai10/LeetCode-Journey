class Solution:
    def closestPrimes(self, left: int, right: int) -> list[int]:
        prime = [True] * (right + 1)
        prime[0] = False
        prime[1] = False
        for i in range(2, int(right ** 0.5) + 1):
            if prime[i]:
                for j in range(i * i, right + 1, i):
                    prime[j] = False

        previous = -1
        answer = [-1, -1]
        minimum = float('inf')
        for i in range(max(2, left), right + 1):
            if prime[i]:
                if previous != -1:
                    if i - previous < minimum:
                        minimum = i - previous
                        answer = [previous, i]
                previous = i

        return answer
        
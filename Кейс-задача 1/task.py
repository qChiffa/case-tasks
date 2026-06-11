def sum_negative_between_min_max(arr):
    if len(arr) < 2:
        return 0

    min_index = arr.index(min(arr))
    max_index = arr.index(max(arr))

    start = min(min_index, max_index) + 1
    end = max(min_index, max_index)

    return sum(x for x in arr[start:end] if x < 0)


if __name__ == "__main__":
    n = int(input())
    A = list(map(int, input().split()))
    print(sum_negative_between_min_max(A))

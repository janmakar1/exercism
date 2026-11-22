public static class EliudsEggs
{
    public static int EggCount(int encodedCount)
    {
        var ones = 0;
        while (encodedCount > 0)
        {
            ones += encodedCount & 1;
            encodedCount /= 2;
        }
        return ones;
    }
}

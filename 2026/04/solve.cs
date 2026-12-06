var dir = (string)AppContext.GetData("EntryPointFileDirectoryPath")!;
var barcodes = File.ReadAllLines(Path.Combine(dir, "input"));

Console.WriteLine($"P1: {barcodes.Sum(Period)}");
Console.WriteLine($"P2: {Period(string.Concat(barcodes))}");

static int Period(string barcode)
{
    for (var p = 1; ; p++)
    {
        var colors = new char[p];
        var fits = true;
        for (var i = 0; i < barcode.Length && fits; i++)
        {
            if (barcode[i] == '?') continue;
            if (colors[i % p] == default) colors[i % p] = barcode[i];
            fits = colors[i % p] == barcode[i];
        }
        if (fits) return p;
    }
}

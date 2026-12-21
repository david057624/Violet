using Microsoft.Win32;
using System.IO;
using System.Security.Cryptography;
using System.Windows;

namespace VioletInjector;

public partial class MainWindow : Window
{
    public MainWindow() => InitializeComponent();

    private async void InspectButton_Click(object sender, RoutedEventArgs e)
    {
        var dialog = new OpenFileDialog
        {
            Title = "Select a file to inspect",
            CheckFileExists = true
        };
        if (dialog.ShowDialog() != true) return;

        var info = new FileInfo(dialog.FileName);
        await using var stream = File.OpenRead(dialog.FileName);
        var hash = await SHA256.HashDataAsync(stream);
        FileDetails.Text =
            $"Name: {info.Name}\nSize: {info.Length:N0} bytes\nSHA-256: {Convert.ToHexString(hash).ToLowerInvariant()}\n\nInspection only — no execution or injection.";
    }
}

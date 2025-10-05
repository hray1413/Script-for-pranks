Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName System.Windows.Forms

[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        Title="Side to Shutdown" Height="200" Width="400" WindowStartupLocation="CenterScreen" ResizeMode="NoResize">
    <Grid Background="#222">
        <TextBlock Name="TitleText" Text="滑動以封印副本" Foreground="White" FontSize="20" HorizontalAlignment="Center" Margin="0,20,0,0"/>
        <Slider Name="ShutdownSlider" Minimum="0" Maximum="100" TickFrequency="1" IsSnapToTickEnabled="True"
                Width="300" Height="40" HorizontalAlignment="Center" VerticalAlignment="Center"/>
        <TextBlock Name="StatusText" Text="" Foreground="LightGray" FontSize="14" HorizontalAlignment="Center" Margin="0,120,0,0"/>
    </Grid>
</Window>
"@

$reader = (New-Object System.Xml.XmlNodeReader $xaml)
$window = [Windows.Markup.XamlReader]::Load($reader)

$slider = $window.FindName("ShutdownSlider")
$statusText = $window.FindName("StatusText")

$slider.Add_ValueChanged({
    $statusText.Text = "副本封印進度：" + [math]::Round($slider.Value) + "%"
})

# 更穩定的滑鼠放開事件
$slider.Add_PreviewMouseLeftButtonUp({
    if ($slider.Value -eq 100) {
        $statusText.Text = "副本已封印，但你被語氣包反擊了…"
        Start-Sleep -Seconds 1
        [System.Windows.Forms.MessageBox]::Show("你以為會關機？Rickroll 啟動！", "Goblin工程師語氣包")
        Start-Process "cmd.exe" "/c start https://www.youtube.com/watch?v=dQw4w9WgXcQ"
    }
})

$window.ShowDialog()

\
    Param()

    Add-Type -AssemblyName PresentationFramework
    Add-Type -AssemblyName PresentationCore
    Add-Type -AssemblyName WindowsBase

    $xaml = @"
    <Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
            xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
            Title="HeavenMS v83 Control Panel" Height="420" Width="640" WindowStartupLocation="CenterScreen">
      <Grid Margin="12">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>

        <TextBlock Text="HeavenMS v83 — Control Panel" FontSize="18" FontWeight="Bold" Margin="0,0,0,8"/>

        <Grid Grid.Row="1">
          <Grid.ColumnDefinitions>
            <ColumnDefinition Width="*"/>
            <ColumnDefinition Width="*"/>
          </Grid.ColumnDefinitions>

          <!-- Left pane -->
          <StackPanel Grid.Column="0" Margin="0,0,8,0">
            <GroupBox Header="Channels">
              <StackPanel Margin="8">
                <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                  <TextBlock Text="Channels:" Width="100"/>
                  <TextBox Name="TbChannels" Width="80" Text="3"/>
                </StackPanel>
                <StackPanel Orientation="Horizontal">
                  <TextBlock Text="Base Port:" Width="100"/>
                  <TextBox Name="TbBasePort" Width="80" Text="7575"/>
                </StackPanel>
              </StackPanel>
            </GroupBox>

            <GroupBox Header="Rates" Margin="0,8,0,0">
              <StackPanel Margin="8">
                <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                  <TextBlock Text="EXP:" Width="100"/>
                  <TextBox Name="TbExp" Width="80" Text="3"/>
                </StackPanel>
                <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                  <TextBlock Text="DROP:" Width="100"/>
                  <TextBox Name="TbDrop" Width="80" Text="2"/>
                </StackPanel>
                <StackPanel Orientation="Horizontal">
                  <TextBlock Text="MESO:" Width="100"/>
                  <TextBox Name="TbMeso" Width="80" Text="2"/>
                </StackPanel>
              </StackPanel>
            </GroupBox>
          </StackPanel>

          <!-- Right pane -->
          <StackPanel Grid.Column="1" Margin="8,0,0,0">
            <GroupBox Header="Network Mode">
              <StackPanel Margin="8">
                <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                  <TextBlock Text="Mode:" Width="100"/>
                  <ComboBox Name="CbMode" Width="160">
                    <ComboBoxItem Content="LOCAL" IsSelected="True"/>
                    <ComboBoxItem Content="LAN"/>
                    <ComboBoxItem Content="WAN"/>
                  </ComboBox>
                </StackPanel>
                <StackPanel Orientation="Horizontal">
                  <TextBlock Text="IP:" Width="100"/>
                  <TextBox Name="TbIP" Width="160" Text="127.0.0.1"/>
                </StackPanel>
              </StackPanel>
            </GroupBox>

            <GroupBox Header="Actions" Margin="0,8,0,0">
              <WrapPanel Margin="8" ItemWidth="140" ItemHeight="32">
                <Button Name="BtnApply" Content="Apply Settings" Width="140" Margin="0,0,8,8"/>
                <Button Name="BtnRestart" Content="Restart Stack" Width="140" Margin="0,0,8,8"/>
                <Button Name="BtnLogs" Content="Tail Logs" Width="140" Margin="0,0,8,8"/>
                <Button Name="BtnSmoke" Content="Run Smoke Tests" Width="140" Margin="0,0,8,8"/>
                <Button Name="BtnConfigDoc" Content="Config Doctor" Width="140" Margin="0,0,8,8"/>
              </WrapPanel>
            </GroupBox>
          </StackPanel>
        </Grid>

        <TextBlock Grid.Row="2" FontSize="12" Foreground="Gray" Text="Tip: For LAN/WAN, set the IP and pick the mode, then Apply. Apply also updates compose ports and firewall for Channels."/>
      </Grid>
    </Window>
"@

    $reader = (New-Object System.Xml.XmlNodeReader (New-Object System.Xml.XmlDocument))
    $xamlDoc = New-Object System.Xml.XmlDocument
    $xamlDoc.LoadXml($xaml)
    $reader = New-Object System.Xml.XmlNodeReader $xamlDoc
    $window = [Windows.Markup.XamlReader]::Load($reader)

    $TbChannels = $window.FindName("TbChannels")
    $TbBasePort = $window.FindName("TbBasePort")
    $TbExp      = $window.FindName("TbExp")
    $TbDrop     = $window.FindName("TbDrop")
    $TbMeso     = $window.FindName("TbMeso")
    $CbMode     = $window.FindName("CbMode")
    $TbIP       = $window.FindName("TbIP")
    $BtnApply   = $window.FindName("BtnApply")
    $BtnRestart = $window.FindName("BtnRestart")
    $BtnLogs    = $window.FindName("BtnLogs")
    $BtnSmoke   = $window.FindName("BtnSmoke")
    $BtnConfig  = $window.FindName("BtnConfigDoc")

    function Get-Mode() {
      return ($CbMode.SelectedItem.Content.ToString())
    }

    $BtnApply.Add_Click({
      try {
        $channels = [int]$TbChannels.Text
        $basePort = [int]$TbBasePort.Text
        $exp = [int]$TbExp.Text
        $drop = [int]$TbDrop.Text
        $meso = [int]$TbMeso.Text
        $mode = Get-Mode
        $ip = $TbIP.Text

        # Apply channels and ports (also patch config.ini, no restart here)
        & .\scripts\channels-tuner.ps1 -Channels $channels -BasePort $basePort -PatchConfigurationIni | Out-Host

        # Apply rates
        & .\scripts\rates-tuner.ps1 -ExpRate $exp -DropRate $drop -MesoRate $meso | Out-Host

        # Apply network mode
        if ($mode -eq "LOCAL") {
          & .\scripts\network-toggle.ps1 -Mode LOCAL -PatchConfigurationIni | Out-Host
        } else {
          & .\scripts\network-toggle.ps1 -Mode $mode -IP $ip -PatchConfigurationIni | Out-Host
        }

        [System.Windows.MessageBox]::Show("Applied settings.", "HeavenMS", "OK", "Information") | Out-Null
      } catch {
        [System.Windows.MessageBox]::Show($_.Exception.Message, "Error", "OK", "Error") | Out-Null
      }
    })

    $BtnRestart.Add_Click({
      try {
        & .\scripts\channels-tuner.ps1 -Channels ([int]$TbChannels.Text) -BasePort ([int]$TbBasePort.Text) -Restart | Out-Host
      } catch {
        [System.Windows.MessageBox]::Show($_.Exception.Message, "Error", "OK", "Error") | Out-Null
      }
    })

    $BtnLogs.Add_Click({
      Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File",".\scripts\tail-logs.ps1"
    })

    $BtnSmoke.Add_Click({
      Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File",".\tests\smoke-tests.ps1"
    })

    $BtnConfig.Add_Click({
      Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File",".\scripts\config-doctor.ps1","-ExportJson"
    })

    $window.ShowDialog() | Out-Null

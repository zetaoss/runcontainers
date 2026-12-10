ARG IMAGE
FROM ${IMAGE}
# bob: pwsh runbox.ps
RUN echo 'Write-Output (1..3 | Measure-Object -Sum).Sum' > runbox.ps && test "$(pwsh runbox.ps)" = 6

@echo off
(
echo services:
echo   dev:
echo     environment:
echo       DISPLAY: host.docker.internal:0
echo       GDK_BACKEND: x11
) > .devcontainer\docker-compose.host.yml

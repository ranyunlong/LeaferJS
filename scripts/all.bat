@echo off
:: 关闭命令回显，让输出更整洁

call pnpm run clear
call pnpm install
call pnpm run dts
call pnpm run core
call pnpm run web
call pnpm run worker
call pnpm run node
call pnpm run miniapp
call pnpm run draw
call pnpm run in
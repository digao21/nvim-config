local function DapToggle()
    if require("dap").session() == nil then
        vim.cmd("DapNew")
    else
        vim.cmd("DapDisconnect")
    end
end

return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio"
    },
    keys = {
        {"<F5>", DapToggle, mode = {"n"}, desc = "Start application on debug mode"},
        {"<leader>db", "<cmd>DapToggleBreakpoint<cr>", mode = {"n"}, desc = "Toggles a breakpoint"}
    },
    config = function()
        local dap, dapui = require("dap"), require("dapui")

        -- Node
        dap.adapters["pwa-node"] = {
            type = "server",
            host = "localhost",
            port = "${port}",
            executable = {
                command = "node",
                -- REQ: update path
                args = {"/home/rodrigolm/.app/dap/js-debug/src/dapDebugServer.js", "${port}"},
            }
        }

        dap.adapters["local-lua"] = {
            type = "executable",
            command = "node",
            args = {
                -- REQ: update path
                "/home/rodrigolm/.app/dap/local-lua-debugger-vscode/extension/debugAdapter.js"
            },
            enrich_config = function(config, on_config)
                if not config["extensionPath"] then
                    local c = vim.deepcopy(config)
                    -- REQ: update path
                    c.extensionPath = "/home/rodrigolm/.app/dap/local-lua-debugger-vscode/"
                    on_config(c)
                else
                    on_config(config)
                end
            end
        }

        -- Changing icons
        vim.fn.sign_define('DapBreakpoint', {text='🔴', texthl='', linehl='', numhl=''})
        vim.fn.sign_define('DapBreakpointRejected', {text='⚪', texthl='', linehl='', numhl=''})
        vim.fn.sign_define('DapStopped', {text='🟡', texthl='', linehl='', numhl=''})

        dapui.setup()
        dap.listeners.before.attach.dapui_config = function()
            dapui.open()
        end
        dap.listeners.before.launch.dapui_config = function()
            dapui.open()
        end
        dap.listeners.before.event_terminated.dapui_config = function()
            dapui.close()
        end
        dap.listeners.before.event_exited.dapui_config = function()
            dapui.close()
        end

        -- You still need to configure require("dap").configurations.file_type
        -- Use .vscode/launch.json instead. Ex.:
        -- {
        --    "version": "0.2.0",
        --    "configurations": [
        --        {
        --            "type": "pwa-node",
        --            "request": "launch",
        --            "name": "DAP-poc",
        --            "cwd": "${workspaceFolder}",
        --            "program": "${workspaceFolder}/bin/index.js",
        --            "console": "integratedTerminal"
        --        }
        --    ]
        --}

    end
}

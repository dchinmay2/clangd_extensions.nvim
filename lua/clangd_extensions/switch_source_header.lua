local api = vim.api
local nvim_get_current_buf = api.nvim_get_current_buf
local utils = require("clangd_extensions.utils")
---@diagnostic disable-next-line: deprecated
local uri_from_bufnr = vim.uri and vim.uri.from_buf or vim.uri_from_bufnr
---@diagnostic disable-next-line: deprecated
local uri_to_fname = vim.uri and vim.uri.to_fname or vim.uri_to_fname

---@class ClangdExt.SwitchSourceHeader
local M = {}

---@param err? lsp.ResponseError
---@param uri? string
local function handler(err, uri)
    utils.validate({
        err = { err, { "table", "nil" }, true },
        uri = { uri, { "string", "nil" }, true },
    })

    if err or not uri or (uri == "") then
        api.nvim_echo(
            { { "Corresponding file cannot be determined" } },
            false,
            {}
        )
    else
        vim.cmd.edit({ args = { vim.fn.fnameescape(uri_to_fname(uri)) } })
    end
end

function M.switch_source_header()
    local bufnr = nvim_get_current_buf()
    utils.buf_request_method("textDocument/switchSourceHeader", {
        uri = uri_from_bufnr(bufnr),
    }, handler, bufnr)
end

return M
-- vim: set ts=4 sts=4 sw=4 et ai si sta:

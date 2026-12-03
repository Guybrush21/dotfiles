return {
  'mrcjkb/rustaceanvim',
  -- must not be lazy-loaded: its ftplugin starts rust-analyzer,
  -- and the neotest adapter only sees that client
  lazy = false,
}

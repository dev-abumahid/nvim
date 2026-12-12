-- Folders hidden from the file tree (Neo-tree) and skipped by Telescope searches.
-- They match at any depth, so `apps/web/.next` and `packages/ui/dist` are covered too.
-- Add or remove a name here and both places follow.
return {
  'node_modules',
  '.git',
  '.next', -- Next.js build output
  'out', -- Next.js static export
  'dist',
  'build',
  'coverage',
  '.turbo',
  '.vercel',
  '.cache',
}

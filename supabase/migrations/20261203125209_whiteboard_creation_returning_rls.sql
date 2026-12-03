-- Evaluate ownership from the new row, not a same-statement lookup of itself.
alter policy workspace_read on public.workspaces using (
 ((select ruach_private.account_active()) and owner_id=(select auth.uid()))
 or ruach_private.can_workspace(id)
);
-- The workspace already exists when a new board is inserted.
alter policy board_read on public.boards using (
 ruach_private.is_owner(workspace_id)
 or ruach_private.board_access(id,'read')
);
{ pkgs, ... }:
{
  services.postgresql = {
    enable = true;
    # Pin PostgreSQL version explicitly because system.stateVersion ("23.05")
    # defaults to removed postgresql_14.
    package = pkgs.postgresql_18;
    ensureUsers = [ { name = "rajdeepsingh"; } ];
    # ensureDatabases=["officialrajdeepsingh"];
    # authentication = pkgs.lib.mkOverride 10 ''
    # type database  DBuser  auth-method
    #  local all       all     trust
    # '';
  };
}

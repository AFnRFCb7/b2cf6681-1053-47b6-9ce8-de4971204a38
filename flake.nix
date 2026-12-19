{
    inputs = { } ;
    outputs =
        { self } :
            {
                lib =
                    { input ? x : x , output ? x : x } :
                        output
                            (
                                { pkgs , config , ... } @module :
                                    let
                                        identified = input module ;
                                        in
                                            with identified ;
                                                {
                                                    config =
                                                        {
                                                            trip =
                                                                {
                                                                    checks =
                                                                        [
                                                                            { check = config.trip.outputs.check { identifier = builtins.throw "5289964713485359" ; expected = { success = false ; } ; } ; name = "no" ; }
                                                                            { check = config.trip.outputs.check { identifier = 1592143755216616 ; expected = { identifier = 1592143755216616 ; success = true ; } ; } ; name = "yes" ; }
                                                                        ] ;
                                                                    outputs =
                                                                        {
                                                                            check =
                                                                                { identifier , expected } :
                                                                                    let
                                                                                        observed = config.trip.outputs.diagnostic identifier ;
                                                                                        in
                                                                                            assert builtins.toJSON expected == observed ;
                                                                                            pkgs.runCommand "check" { nativeBuildInputs = [ pkgs.coreutils ] ; } ''touch "$out"'' ;
                                                                            diagnostic =
                                                                                identifier :
                                                                                    let
                                                                                        eval =
                                                                                            builtins.tryEval
                                                                                                (
                                                                                                    builtins.deepSeq
                                                                                                        (
                                                                                                            builtins.toJSON
                                                                                                                {
                                                                                                                    identifier = identifier ;
                                                                                                                    success = true ;
                                                                                                                }
                                                                                                        )
                                                                                                        (
                                                                                                            builtins.toJSON
                                                                                                                {
                                                                                                                    identifier = identifier ;
                                                                                                                    success = true ;
                                                                                                                }
                                                                                                        )
                                                                                                ) ;
                                                                                        in
                                                                                            if eval.success then eval.value
                                                                                            else builtins.toJSON { success = false ; } ;
                                                                            use = identifier : builtins.throw ( config.trip.outputs.diagnostic identifier ) ;
                                                                        } ;
                                                                } ;
                                                        } ;
                                                    key = "1336848917981699" ;
                                                    options.trip =
                                                        {
                                                            checks =
                                                                lib.mkOption
                                                                    {
                                                                        type =
                                                                            let
                                                                                type =
                                                                                    lib.types.submodule
                                                                                        {
                                                                                            options =
                                                                                                {
                                                                                                    name = lib.mkOption { type = lib.types.str ; } ;
                                                                                                    check = lib.mkOption { type = lib.types.package ; } ;
                                                                                                } ;
                                                                                        } ;
                                                                                    in lib.types.listOf type ;
                                                                    } ;
                                                            outputs =
                                                                {
                                                                    check = lib.mkOption { readOnly = true ; type = lib.types.functionTo lib.types.package ; } ;
                                                                    diagnostic = lib.mkOption { readOnly = true ; type = lib.types.functionTo lib.types.str ; } ;
                                                                    use = lib.mkOption { readOnly = true ; type = lib.types.functionTo lib.types.package ; } ;
                                                                } ;
                                                        } ;
                                                }
                            ) ;
            } ;
}
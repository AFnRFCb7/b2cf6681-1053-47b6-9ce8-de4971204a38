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
                                                                            {
                                                                                check = config.trip.outputs.check { object = 7865479447856556 ; message = 6892271752897457 ; success = true ; value = 7865479447856556 ; } ;
                                                                                description = "easy pass" ;
                                                                                enable = true ;
                                                                            }
                                                                            {
                                                                                check = config.trip.outputs.check { object = builtins.throw "1646798436595839" ; message = 7584354715692564 ; success = false ; value = false ; } ;
                                                                                description = "easy catchable failure.  there is no way to script the failure message verification but it should contain 7584354715692564." ;
                                                                                enable = true ;
                                                                            }
                                                                            {
                                                                                check = config.trip.outputs.check { object = builtins.abort "9886931698315139" ; message = builtins.throw "8862155217139725" ; success = builtins.throw "8412792646267761" ; value = builtins.throw "5224924452851382" ; } ;
                                                                                description =
                                                                                    ''
                                                                                        hard uncatchable failure.
                                                                                        since trip can not catch the failure it just BLOWS UP.
                                                                                        since message, success, and value are never evaluated, their values do not matter.
                                                                                        if manually triggered the error message should say
                                                                                            error: evaluation aborted with the following error message: '9886931698315139'
                                                                                        and not much else
                                                                                    '' ;
                                                                                enable = false ;
                                                                            }
                                                                            {
                                                                                check = config.trip.outputs.check { object = builtins.throw "9394852698989723" ; message = builtins.throw "1639255897619158" ; success = false ; value = false ; } ;
                                                                                description =
                                                                                    ''
                                                                                        easy catchable failure.
                                                                                        the message contains an easy catchable failure.
                                                                                        it does not blow up but the messaging is not good.
                                                                                        it is not possible to script the message verification.
                                                                                        it should contain 1639255897619158 but unfortunabley it will hide 9394852698989723.
                                                                                        basicly the caller will have to debug message and then rerun and then get the real diagnostic
                                                                                     '' ;
                                                                                enable = true ;
                                                                            }
                                                                            {
                                                                                check = config.trip.outputs.check { object = builtins.throw "3749456384377734" ; message = builtins.abort "8958552539299355" ; success = builtins.throw "9927651793323988" ; value = builtins.throw "6159122115133824" ; } ;
                                                                                description =
                                                                                    ''
                                                                                        easy catchable failure.
                                                                                        however message contains a hard uncatchable failure.
                                                                                        since trip can not catch the failure it just blows up.
                                                                                        since success and value are never evaluated, their values do not matter.
                                                                                        if manually triggered the error message should say
                                                                                            error: evaluation aborted with the following error message: '8958552539299355'
                                                                                        not much else
                                                                                    '' ;
                                                                                enable = false ;
                                                                            }
                                                                        ] ;
                                                                    outputs =
                                                                        {
                                                                            check =
                                                                                { message , object , success , value } :
                                                                                    let
                                                                                        observed = builtins.tryEval ( config.trip.outputs.execute { object = object ; message = message ; } ) ;
                                                                                        expected = { success = success ; value = value ; } ;
                                                                                        in
                                                                                            assert expected == observed || builtins.throw ( builtins.toJSON { inherit expected ; inherit observed ; } ) ;
                                                                                            pkgs.runCommand "check" { nativeBuildInputs = [ pkgs.coreutils ] ; } ''touch "$out"'' ;
                                                                            execute = { object , message } :
                                                                                let
                                                                                    eval = builtins.tryEval ( builtins.deepSeq object object ) ;
                                                                                    in
                                                                                        if eval.success then eval.value
                                                                                        else builtins.throw ( builtins.toJSON { inherit message ; success = false ; } ) ;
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
                                                                                                    check = lib.mkOption { type = lib.types.package ; } ;
                                                                                                    description = lib.mkOption { type = lib.types.str ; } ;
                                                                                                    enable = lib.mkOption { type = lib.types.bool ; } ;
                                                                                                } ;
                                                                                        } ;
                                                                                    in lib.types.listOf type ;
                                                                    } ;
                                                            outputs =
                                                                {
                                                                    check = lib.mkOption { readOnly = true ; type = lib.types.functionTo lib.types.package ; } ;
                                                                    execute = lib.mkOption { readOnly = true ; type = lib.types.functionTo lib.types.anything ; } ;
                                                                } ;
                                                        } ;
                                                }
                            ) ;
            } ;
}
  services.mysql = { 
     enable = true; 
     package = pkgs.mysql84; 
     initialDatabases = [ 
       { name = "limesurvey"; } 
     ]; 
     ensureDatabases = [ 
       "limesurvey"  
     ]; 
     ensureUsers = [ 
       { 
         name = "limesurvey"; 
         ensurePermissions = { 
           "limesurvey.*" = "ALL PRIVILEGES"; 
         }; 
       } 
       { 
         name = "username"; 
         ensurePermissions = { 
           "limesurvey.*" = "ALL PRIVILEGES"; 
         }; 
       } 
     ];      
   };
   
   services.httpd = { 
     enable = true; 
     enablePHP = true; 
     phpPackage = pkgs.php.buildEnv { 
        extensions = ({ enabled, all }: enabled ++ (with all; [ 
        xdebug 
       ])); 
       extraConfig = '' 
         max_input_vars = 5000; 
         post_max_size = 32M; 
         upload_max_filesize = 32M; 
       ''; 
     }; 
     mpm = "prefork"; 
     virtualHosts = { 
      "limesurvey" = { 
         listen = [ 
           { 
            ip = "127.0.0.1"; 
            port = 7402; 
            ssl = false; 
           }]; 
         documentRoot = "/var/lib/limesurvey"; 
         extraConfig = '' 
            ServerName 127.0.0.1 
            DocumentRoot "/var/www/limesurvey" 
            <Directory "/var/www/limesurvey"> 
              AllowOverride All 
              Require all granted 
            </Directory> 
        ''; 
         }; 
       }; 
     };

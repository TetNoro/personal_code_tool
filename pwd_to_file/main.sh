show_help() {
  echo "Usage: $bash pathcreator.bs [PATH] [OPTIONS]"
  echo "       $bash pathcreator.bs --path | -p [PATH]"
  echo " "
  echo " "
  echo "Options:"
  echo "  -h, --help          Display this help message"
  echo "  -o, --overwrite     Overwrite the file is exist"
  echo "  -b, --backup        Change the backup folder"
  echo "  -n, --no_backup     Disable backup"
  echo "  -f, --file          specify the file (you can do usint the path in first argument)"
  echo "  -v  --verbose       show the content of the file"
  echo " "
  echo " "
  echo "output the path where this command in executed in a file"
}


save_filename() {
    if [[ "$filename" = "" ]]; then
        filename=$1
    else
        echo "you alredy speficy the path before, idk what i'll do"
        echo " "
        echo " "
        show_help
        exit 3
    fi
}


if [ $# -lt 1 ]; then
    show_help
    exit 2;
fi


backup=backup_pathcreator/
first_arg=false
create_backup_folder=true
overwrite=false

while test $# -gt 0; do
    case "$1" in
        -h | --help)
            show_help
            exit 0
            ;;
        -b | --backup)
            if [[ $first_arg = "false" ]]; then 
                first_arg=true
            fi
            shift
            backup=$1
            shift
            ;;
        -f | --file)
            if [[ $first_arg = "false" ]]; then 
                first_arg=true
            fi
            shift
            save_filename $1
            shift
            ;;
        -n | --no_backup)
            shift
            create_backup_folder=false
            ;;
        -v | --verbose)
            verbose="true"
            shift
            ;;
        -o | --overwrite)
            overwrite="true"
            shift
            ;;
        *)
            if [[ $first_arg = "false" ]]; then
                 first_arg=true
                 save_filename $1
                 shift
            else
                 echo "$1 is not the first argument, idk what is the path"
                 echo " "
                 echo " "
                 show_help
                 exit 1
            fi
            ;;
    esac
done  




if [[ $create_backup_folder = "true" ]]; then
    mkdir -p $backup
    [ -f $filename ] && mv "$filename" "$backup/$filename $(date +"%F_%T")"
fi


[[ $overwrite == 'true' ]] && echo "$(pwd)" > "$filename" || echo "$(pwd)" >> "$filename"


if [[ $verbose = "true" ]]; then
    echo "El contenido del archivo
    
    $(cat $filename)"
fi

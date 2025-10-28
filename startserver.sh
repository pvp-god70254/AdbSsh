port=$1
file=$2

if [[ $# -lt 1 ]]; then
  echo "port missing using ssh port 5555"
  port=5555
  echo "bash - directory missing use the exact directory of the main.sh file"
  exit
elif [[ $# -lt 2 ]]; then
  echo "bash - directory missing use the exact directory of the main.sh file"
  exit
fi

dir=$(pwd)
a=""

if [[ $dir != '' ]]; then
  a="/"
fi

echo -e "forwared to ssh - use \x1b[38;2;255;127;127mssh -p ${port} user@<ip>"
sshd -p $port -o "ForceCommand bash ${dir}${a}${file}" -D
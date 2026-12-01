S_TITLE='Debug like a pro: read its logs, peek at its config, and inspect its status.'
S_CMD='podman logs web | tail -3
podman exec web cat /etc/nginx/conf.d/default.conf | head -5
podman inspect web --format '\''{{.State.Status}} {{.NetworkSettings.Ports}}'\'''
S_WHY='logs, exec and inspect are your three debugging tools.'
S_DOES='Shows the container'\''s recent log lines, reads a file inside it, and pulls its status and ports from inspect.'
S_PARTS='podman	Container engine (works like docker)
logs	show a container'\''s output
|	pipe: send the output of the left command into the next one
tail	Show the last lines of a file (default 10)
-3	show the last 3 lines
exec	run a command inside a running container
web	the container to run it in
cat	Print a file'\''s contents
/etc/nginx/conf.d/default.conf	nginx'\''s config folder
head	Show the first lines of a file (default 10)
-5	show the first 5 lines
inspect	show a container'\''s or image'\''s full details
--format '\''{{.State.Status}} {{.NetworkSettings.Ports}}'\''	pick exactly which fields to print'
S_EXPECT='nginx access lines (from your curl)
server { listen 80; ...
running map[80/tcp:[{0.0.0.0 8080}]]'
S_CHECK=''
